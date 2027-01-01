import Foundation
import Security
import Darwin

// Keep this key and JSON shape in lockstep with
// shared/osmium_network/lib/account_vault.dart (`AccountVault`). The CLI is a
// native target, so it performs the same Keychain read/write without starting
// a Flutter engine.
private let accountSessionKey = "osmium_account_session_v1"
private let deviceSecretKey = "osmium_device_secret"
private let flutterSecureStorageService = "flutter_secure_storage_service"
// SecureStorageService intentionally leaves kSecAttrAccessGroup unset.
// Keeping the default login keychain (rather than an app-group keychain) is
// what lets this helper share AccountVault with the Flutter app.
private let appBundleIdentifier = "com.osmium.osmiumMac"
private let defaultAPIBaseURL = "https://api.osmium.org.cn"
private let clientVersion = "1.4.1.0"
private let agreementsRequiredServerCode = 1016

private enum CLIError: Error {
  case usage(String)
  case message(String)
  case http(Int)
  case invalidResponse
  case agreementsRequired
  case agreementsUnavailable
  case twoFactorRequired
  case server(code: String, status: Int, message: String)
  case emailTwoFactorDeliveryFailed

  var text: String {
    switch self {
    case .usage(let message), .message(let message): return message
    case .http(let status): return "request_failed (HTTP \(status))"
    case .invalidResponse: return "invalid_server_response"
    case .agreementsRequired:
      return "Review the current terms and privacy policy, then re-run with --accept-agreements."
    case .agreementsUnavailable:
      return "Unable to load or validate the current terms and privacy policy."
    case .twoFactorRequired:
      return "Two-factor authentication code required. Re-run with --code-stdin for TOTP or --email-code-stdin for email 2FA."
    case .server(_, _, let message): return message
    case .emailTwoFactorDeliveryFailed:
      return "Unable to send the email two-factor authentication code."
    }
  }

  var code: String {
    switch self {
    case .agreementsRequired: return "agreements_required"
    case .agreementsUnavailable: return "agreements_unavailable"
    case .twoFactorRequired: return "two_factor_required"
    case .server(let code, _, _): return code
    case .emailTwoFactorDeliveryFailed: return "email_2fa_delivery_failed"
    case .usage(_): return "usage_error"
    case .message(_), .http(_), .invalidResponse: return "error"
    }
  }

  var status: Int? {
    if case .server(_, let status, _) = self { return status }
    if case .agreementsRequired = self { return 428 }
    if case .twoFactorRequired = self { return 102 }
    return nil
  }
}

private struct DeviceIdentity {
  let id: String
  let name: String
  let secret: String

  static func loadOrCreate() throws -> DeviceIdentity {
    let defaults = UserDefaults(suiteName: appBundleIdentifier) ?? .standard
    var id = defaults.string(forKey: "flutter.osmium_device_id") ?? defaults.string(forKey: "osmium_device_id") ?? ""
    if id.filter(\.isNumber).count != 9 {
      id = String(Int.random(in: 1...9)) + String((0..<8).map { _ in Int.random(in: 0...9) }.map(String.init).joined())
    } else {
      id = String(id.filter(\.isNumber))
    }

    defaults.set(id, forKey: "flutter.osmium_device_id")
    var secret = (try FlutterKeychain.readString(account: deviceSecretKey) ?? "")
      .trimmingCharacters(in: .whitespacesAndNewlines)
    if secret.count < 16 {
      let legacy = (defaults.string(forKey: "flutter.osmium_device_secret") ?? defaults.string(forKey: "osmium_device_secret") ?? "")
        .trimmingCharacters(in: .whitespacesAndNewlines)
      if legacy.count >= 16 {
        secret = legacy
        try FlutterKeychain.writeString(account: deviceSecretKey, value: secret)
        defaults.removeObject(forKey: "osmium_device_secret")
      }
    }
    if secret.count < 16 {
      var bytes = [UInt8](repeating: 0, count: 32)
      guard SecRandomCopyBytes(kSecRandomDefault, bytes.count, &bytes) == errSecSuccess else {
        throw CLIError.message("device_secret_unavailable")
      }
      secret = Data(bytes).base64EncodedString()
        .replacingOccurrences(of: "+", with: "-")
        .replacingOccurrences(of: "/", with: "_")
        .replacingOccurrences(of: "=", with: "")
      try FlutterKeychain.writeString(account: deviceSecretKey, value: secret)
      defaults.removeObject(forKey: "osmium_device_secret")
    }

    defaults.removeObject(forKey: "flutter.osmium_device_secret")
    defaults.removeObject(forKey: "osmium_device_secret")
    let savedName = defaults.string(forKey: "flutter.osmium_device_name")?.trimmingCharacters(in: .whitespacesAndNewlines)
    let name = (savedName?.isEmpty == false ? savedName! : nil)
      ?? Host.current().localizedName
      ?? ProcessInfo.processInfo.hostName
    if defaults.string(forKey: "flutter.osmium_device_name") == nil {
      defaults.set(name, forKey: "flutter.osmium_device_name")
    }
    return DeviceIdentity(id: id, name: name, secret: secret)
  }
}

private enum FlutterKeychain {
  static func readData(account: String) throws -> Data? {
    let query: [CFString: Any] = [
      kSecClass: kSecClassGenericPassword,
      kSecAttrAccount: account,
      kSecAttrService: flutterSecureStorageService,
      kSecAttrSynchronizable: false,
      kSecUseDataProtectionKeychain: false,
      kSecReturnData: true,
      kSecMatchLimit: kSecMatchLimitOne,
    ]
    var item: CFTypeRef?
    let status = SecItemCopyMatching(query as CFDictionary, &item)
    if status == errSecItemNotFound { return nil }
    guard status == errSecSuccess else { throw CLIError.message("keychain_read_failed (\(status))") }
    guard let data = item as? Data else { throw CLIError.message("invalid_account_vault") }
    return data
  }

  static func writeData(account: String, data: Data) throws {
    let query: [CFString: Any] = [
      kSecClass: kSecClassGenericPassword,
      kSecAttrAccount: account,
      kSecAttrService: flutterSecureStorageService,
      kSecAttrSynchronizable: false,
      kSecUseDataProtectionKeychain: false,
    ]
    let updateStatus = SecItemUpdate(query as CFDictionary, [kSecValueData: data] as CFDictionary)
    if updateStatus == errSecSuccess { return }
    guard updateStatus == errSecItemNotFound else {
      throw CLIError.message("keychain_write_failed (\(updateStatus))")
    }
    var add = query
    add[kSecValueData] = data
    let addStatus = SecItemAdd(add as CFDictionary, nil)
    guard addStatus == errSecSuccess else { throw CLIError.message("keychain_write_failed (\(addStatus))") }
  }

  static func readString(account: String) throws -> String? {
    guard let data = try readData(account: account) else { return nil }
    guard let value = String(data: data, encoding: .utf8) else {
      throw CLIError.message("invalid_keychain_value")
    }
    return value
  }

  static func writeString(account: String, value: String) throws {
    try writeData(account: account, data: Data(value.utf8))
  }

  static func read() throws -> [String: Any]? {
    guard let data = try readData(account: accountSessionKey) else { return nil }
    guard let value = try JSONSerialization.jsonObject(with: data) as? [String: Any]
    else { throw CLIError.message("invalid_account_vault") }
    return value
  }

  static func write(_ value: [String: Any]) throws {
    let data = try JSONSerialization.data(withJSONObject: value, options: [.sortedKeys])
    try writeData(account: accountSessionKey, data: data)
  }
}

private struct AgreementConsent {
  let terms: String
  let privacy: String

  var headers: [String: String] {
    ["X-Osmium-Terms": terms, "X-Osmium-Privacy": privacy]
  }
}

private struct HTTPResponse {
  let status: Int
  let body: [String: Any]
}

private final class RedirectPolicy: NSObject, URLSessionTaskDelegate {
  func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                  newRequest request: URLRequest, completionHandler: @escaping (URLRequest?) -> Void) {
    completionHandler(nil)
  }
}

private final class APIClient {
  let baseURL: URL
  let session: URLSession

  init() throws {
    let defaults = UserDefaults(suiteName: appBundleIdentifier) ?? .standard
    var selected = defaultAPIBaseURL
    if let text = defaults.string(forKey: "flutter.osmium_settings_v1") {
      guard let settings = try JSONSerialization.jsonObject(with: Data(text.utf8)) as? [String: Any] else {
        throw CLIError.message("invalid_server_settings")
      }
      if let configured = settings["signalingServerOverride"] as? String, !configured.isEmpty {
        selected = configured.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
      }
    }
    if let configured = ProcessInfo.processInfo.environment["OSMIUM_API_BASE_URL"],
       configured.trimmingCharacters(in: CharacterSet(charactersIn: "/")) != selected {
      throw CLIError.message("server_selection_mismatch")
    }
    guard let url = URL(string: selected), url.scheme?.lowercased() == "https",
          let host = url.host, !host.isEmpty, url.user == nil, url.password == nil,
          url.query == nil, url.fragment == nil, url.path.isEmpty else {
      throw CLIError.message("api_base_url_must_be_https")
    }
    baseURL = url
    let configuration = URLSessionConfiguration.ephemeral
    configuration.timeoutIntervalForRequest = 20
    configuration.timeoutIntervalForResource = 30
    configuration.httpShouldSetCookies = false
    configuration.urlCredentialStorage = nil
    configuration.urlCache = nil
    session = URLSession(configuration: configuration, delegate: RedirectPolicy(), delegateQueue: nil)
  }

  deinit {
    session.invalidateAndCancel()
  }

  func get(_ path: String) throws -> HTTPResponse {
    try request("GET", path: path, body: nil, headers: [:])
  }

  func post(_ path: String, body: [String: Any], headers: [String: String] = [:]) throws -> HTTPResponse {
    try request("POST", path: path, body: body, headers: headers)
  }

  func agreementConsent() throws -> AgreementConsent {
    let response = try get("/api/legal")
    guard response.status == 200,
          response.body["ok"] as? Bool == true,
          let data = response.body["data"] as? [String: Any],
          let terms = data["terms"] as? String,
          let privacy = data["privacy"] as? String,
          Self.validDigest(terms), Self.validDigest(privacy),
          let rawDocuments = data["documents"] as? [Any]
    else { throw CLIError.agreementsUnavailable }

    var documents: [String: String] = [:]
    for raw in rawDocuments {
      guard let document = raw as? [String: Any],
            let id = document["id"] as? String,
            let hash = document["hash"] as? String,
            Self.validDigest(hash), documents[id] == nil else {
        throw CLIError.agreementsUnavailable
      }
      documents[id] = hash
    }
    guard documents.count == 4,
          documents["terms"] == terms,
          documents["privacy"] == privacy,
          documents["cross-border"] != nil,
          documents["recipients"] != nil else {
      throw CLIError.agreementsUnavailable
    }
    return AgreementConsent(terms: terms, privacy: privacy)
  }

  private static func validDigest(_ value: String) -> Bool {
    value.count == 64 && value == value.lowercased() && value.allSatisfy(\.isHexDigit)
  }

  private func request(
    _ method: String,
    path: String,
    body: [String: Any]?,
    headers: [String: String]
  ) throws -> HTTPResponse {
    let url = baseURL.appendingPathComponent(path.trimmingCharacters(in: CharacterSet(charactersIn: "/")))
    var request = URLRequest(url: url)
    request.httpMethod = method
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")
    request.setValue("Osmium-Mac/\(clientVersion)", forHTTPHeaderField: "User-Agent")
    request.setValue(clientVersion, forHTTPHeaderField: "X-Client-Version")
    for (name, value) in headers {
      request.setValue(value, forHTTPHeaderField: name)
    }
    if let body {
      request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
    }

    let semaphore = DispatchSemaphore(value: 0)
    var result: Result<HTTPResponse, Error> = .failure(CLIError.message("network_request_failed"))
    let task = session.dataTask(with: request) { data, response, error in
      defer { semaphore.signal() }
      if let error {
        result = .failure(error)
        return
      }
      guard let http = response as? HTTPURLResponse, http.url == url, !(300..<400).contains(http.statusCode),
            let data, data.count <= 4194304,
            let object = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
      else {
        result = .failure(CLIError.invalidResponse)
        return
      }
      result = .success(HTTPResponse(status: http.statusCode, body: object))
    }
    task.resume()
    semaphore.wait()
    return try result.get()
  }
}

private struct Output {
  let json: Bool

  func success(_ fields: [String: Any]) -> Never {
    emit(["ok": true].merging(fields) { _, next in next })
    exit(EXIT_SUCCESS)
  }

  func failure(_ error: CLIError) -> Never {
    var fields: [String: Any] = ["ok": false, "error": error.text, "code": error.code]
    if let status = error.status { fields["status"] = status }
    if case .twoFactorRequired = error { fields["requires_code"] = true }
    emit(fields)
    exit(EXIT_FAILURE)
  }

  func help(_ usage: String) -> Never {
    if json {
      emit(["ok": true, "usage": usage])
    } else {
      print(usage)
    }
    exit(EXIT_SUCCESS)
  }

  private func emit(_ fields: [String: Any]) {
    if json {
      if let data = try? JSONSerialization.data(withJSONObject: fields, options: [.sortedKeys]),
         let text = String(data: data, encoding: .utf8) {
        print(text)
      }
    } else if fields["ok"] as? Bool == true {
      print("ok")
    } else {
      FileHandle.standardError.write(Data("\(fields["error"] ?? "error")\n".utf8))
    }
  }
}

@main
struct OsmiumCLI {
  private static let usage = "usage: osmium-cli account login-key --key-stdin [--code-stdin|--email-code-stdin] --accept-agreements --json | account whoami --json"

  static func main() {
    let arguments = Array(CommandLine.arguments.dropFirst())
    let output = Output(json: arguments.contains("--json"))
    if arguments.contains("--help") || arguments == ["help"] {
      output.help(usage)
    }
    do {
      guard arguments.count >= 2, arguments[0] == "account" else {
        throw CLIError.usage(usage)
      }
      switch arguments[1] {
      case "whoami":
        try whoami(output)
      case "login-key":
        try loginKey(arguments, output: output)
      default:
        throw CLIError.usage("unknown account command")
      }
    } catch let error as CLIError {
      output.failure(error)
    } catch {
      output.failure(.message("account_operation_failed"))
    }
  }

  private static func whoami(_ output: Output) throws {
    let root = try FlutterKeychain.read()
    guard let root, let userID = root["user_id"] as? String, !userID.isEmpty,
          let stoken = root["stoken"] as? String, !stoken.isEmpty else {
      output.failure(.message("not_authenticated"))
    }
    let now = Int(Date().timeIntervalSince1970)
    let expiry = (root["stoken_expires_at"] as? NSNumber)?.intValue ?? 0
    let authenticated = expiry <= 0 || expiry > now + 30
    guard authenticated else { output.failure(.message("session_expired")) }
    output.success(safeUser(root, status: "authenticated"))
  }

  private static func loginKey(_ arguments: [String], output: Output) throws {
    guard arguments.contains("--key-stdin") else {
      throw CLIError.usage("account login-key requires --key-stdin")
    }
    guard arguments.contains("--accept-agreements") else {
      throw CLIError.agreementsRequired
    }
    let codeFromStdin = arguments.contains("--code-stdin")
    let emailCodeFromStdin = arguments.contains("--email-code-stdin")
    guard !(codeFromStdin && emailCodeFromStdin) else {
      throw CLIError.usage("choose one of --code-stdin or --email-code-stdin")
    }
    let allowedArguments: Set<String> = [
      "--key-stdin", "--code-stdin", "--email-code-stdin", "--accept-agreements", "--json",
    ]
    for argument in arguments.dropFirst(2) where !allowedArguments.contains(argument) {
      throw CLIError.usage("unsupported argument: use --help")
    }
    let original = try FlutterKeychain.read()
    if let token = original?["stoken"] as? String, !token.isEmpty {
      let expiry = (original?["stoken_expires_at"] as? NSNumber)?.intValue ?? 0
      guard expiry > 0 && expiry <= Int(Date().timeIntervalSince1970) else {
        throw CLIError.message("already_authenticated")
      }
    }
    guard let key = readSecretInput(), key.hasPrefix("osmk_"), key.count >= 24 else {
      throw CLIError.message("missing_login_key")
    }
    let api = try APIClient()
    let consent = try api.agreementConsent()
    let identity = try DeviceIdentity.loadOrCreate()
    let initial = try api.post("/api/auth/login/key", body: [
      "login_key": key,
      "device_id": identity.id,
      "device_name": identity.name,
      "os_version": "macOS \(ProcessInfo.processInfo.operatingSystemVersionString)",
      "device_secret": identity.secret,
    ], headers: consent.headers)
    var response = initial
    var envelope = response.body
    if (envelope["code"] as? NSNumber)?.intValue == agreementsRequiredServerCode {
      throw serverError(response, fallback: "agreements_required")
    }
    let initialCode = (envelope["code"] as? NSNumber)?.intValue ?? 0
    if initialCode == 102 {
      guard let challenge = envelope["data"] as? [String: Any],
            let twoFaToken = challenge["two_fa_token"] as? String, !twoFaToken.isEmpty else {
        throw CLIError.server(code: "two_factor_required", status: initial.status,
                              message: "The server did not return a two-factor challenge token.")
      }
      if emailCodeFromStdin {
        let sent = try api.post("/api/auth/login/2fa/email/send-code", body: [
          "two_fa_token": twoFaToken,
        ], headers: consent.headers)
        guard sent.status == 200, sent.body["ok"] as? Bool == true else {
          throw serverError(sent, fallback: "email_2fa_delivery_failed")
        }
        guard let emailCode = readSecretInput(limit: 6), emailCode.count == 6, emailCode.utf8.allSatisfy({ (48...57).contains($0) }) else {
          throw CLIError.message("missing_email_code")
        }
        response = try api.post("/api/auth/login/2fa/verify", body: [
          "two_fa_token": twoFaToken,
          "code": emailCode,
          "factor": "email",
        ], headers: consent.headers)
        envelope = response.body
      } else if codeFromStdin {
        guard let code = readSecretInput(limit: 6), code.count == 6, code.utf8.allSatisfy({ (48...57).contains($0) }) else {
          throw CLIError.message("missing_verification_code")
        }
        response = try api.post("/api/auth/login/2fa/verify", body: [
          "two_fa_token": twoFaToken,
          "code": code,
        ], headers: consent.headers)
        envelope = response.body
      } else {
        throw CLIError.twoFactorRequired
      }
      if (envelope["code"] as? NSNumber)?.intValue == agreementsRequiredServerCode {
        throw serverError(response, fallback: "agreements_required")
      }
    }
    guard response.status == 200, envelope["ok"] as? Bool == true, envelope["code"] as? Int == 0,
          var data = envelope["data"] as? [String: Any],
          let userID = data["user_id"] as? String, !userID.isEmpty,
          data["token_scope"] as? String == "client",
          data["device_id"] as? String == identity.id,
          let stoken = data["stoken"] as? String, stoken.hasPrefix("st_"),
          let ltoken = data["ltoken"] as? String, ltoken.hasPrefix("lt_"),
          let stokenTtl = data["stoken_expires_in"] as? Int, (1...315360000).contains(stokenTtl),
          let ltokenTtl = data["ltoken_expires_in"] as? Int, (1...315360000).contains(ltokenTtl) else {
      throw serverError(response, fallback: "login_failed")
    }
    let now = Int(Date().timeIntervalSince1970)
    data["stoken_expires_at"] = now + stokenTtl
    data["ltoken_expires_at"] = now + ltokenTtl
    var root = try FlutterKeychain.read() ?? [:]
    guard (root["stoken"] as? String) == (original?["stoken"] as? String),
          try APIClient().baseURL == api.baseURL else {
      throw CLIError.message("account_changed")
    }
    let sessionKeys = ["user_id", "email", "recovery_email", "has_recovery_email", "username", "avatar_data",
                       "avatar_review", "stoken", "stoken_expires_at", "ltoken", "ltoken_expires_at",
                       "account_status", "locked", "has_email", "has_password", "two_fa_enabled", "device_id"]
    for key in sessionKeys { root.removeValue(forKey: key) }
    root["_account_service"] = api.baseURL.absoluteString
    for key in sessionKeys {
      if let value = data[key] { root[key] = value }
    }
    try FlutterKeychain.write(root)
    output.success(safeUser(root, status: "authenticated"))
  }

  private static func readSecretInput(limit: Int = 128) -> String? {
    var bytes: [UInt8] = []
    defer { bytes.withUnsafeMutableBytes { buffer in
      if let start = buffer.baseAddress { _ = memset_s(start, buffer.count, 0, buffer.count) }
    } }
    while true {
      let byte = fgetc(stdin)
      if byte == EOF || byte == 10 { break }
      if byte == 13 {
        let next = fgetc(stdin)
        if next != EOF && next != 10 { return nil }
        break
      }
      guard (33...126).contains(byte), bytes.count < limit else { return nil }
      bytes.append(UInt8(byte))
    }
    return bytes.isEmpty ? nil : String(bytes: bytes, encoding: .ascii)
  }

  private static func serverError(_ response: HTTPResponse, fallback: String) -> CLIError {
    let status = response.status
    let numeric = (response.body["code"] as? NSNumber)?.intValue ?? status
    let code: String
    switch numeric {
    case 1016: code = "agreements_required"
    case 2001: code = "forbidden"
    case 2019: code = "login_key_invalid"
    case 3008: code = "otp_invalid"
    case 3013: code = "signature_invalid"
    case 3014: code = "replay_detected"
    case 3019: code = "two_factor_invalid"
    case 3020: code = "two_factor_expired"
    default: code = fallback
    }
    return .server(code: code, status: status, message: code)
  }

  private static func safeUser(_ root: [String: Any], status: String) -> [String: Any] {
    var user: [String: Any] = [
      "id": root["user_id"] ?? "",
      "username": root["username"] ?? "",
      "email": redactEmail(root["email"] as? String ?? ""),
      "status": status,
    ]
    if let device = root["device_id"] as? String, !device.isEmpty { user["device_id"] = device }
    if let expiry = root["stoken_expires_at"] { user["expires_at"] = expiry }
    // Deliberately keep stoken/ltoken and avatar data out of CLI output.
    return ["user": user]
  }

  private static func redactEmail(_ value: String) -> String {
    let parts = value.split(separator: "@", maxSplits: 1).map(String.init)
    guard parts.count == 2, !parts[0].isEmpty else { return "" }
    let prefix = String(parts[0].prefix(parts[0].count > 3 ? 2 : 1))
    return "\(prefix)***@\(parts[1])"
  }
}
