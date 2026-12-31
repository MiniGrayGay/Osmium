import Foundation
import Security

// Keep this key and JSON shape in lockstep with
// shared/osmium_network/lib/account_vault.dart (`AccountVault`). The CLI is a
// native target, so it performs the same Keychain read/write without starting
// a Flutter engine.
private let accountSessionKey = "osmium_account_session_v1"
private let flutterSecureStorageService = "flutter_secure_storage_service"
// SecureStorageService intentionally leaves kSecAttrAccessGroup unset.
// Keeping the default login keychain (rather than an app-group keychain) is
// what lets this helper share AccountVault with the Flutter app.
private let appBundleIdentifier = "com.osmium.osmiumMac"
private let defaultAPIBaseURL = "https://api.osmium.org.cn"
private let clientVersion = "1.4.1.0"

private enum CLIError: Error {
  case usage(String)
  case message(String)
  case http(Int)
  case invalidResponse

  var text: String {
    switch self {
    case .usage(let message), .message(let message): return message
    case .http(let status): return "request_failed (HTTP \(status))"
    case .invalidResponse: return "invalid_server_response"
    }
  }
}

private struct DeviceIdentity {
  let id: String
  let name: String
  let secret: String

  static func loadOrCreate() -> DeviceIdentity {
    let defaults = UserDefaults(suiteName: appBundleIdentifier) ?? .standard
    var id = defaults.string(forKey: "osmium_device_id") ?? ""
    if id.filter(\.isNumber).count != 9 {
      id = String(Int.random(in: 1...9)) + String((0..<8).map { _ in Int.random(in: 0...9) }.map(String.init).joined())
      defaults.set(id, forKey: "osmium_device_id")
    } else {
      id = String(id.filter(\.isNumber))
    }

    var secret = (defaults.string(forKey: "osmium_device_secret") ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
    if secret.count < 16 {
      var bytes = [UInt8](repeating: 0, count: 32)
      _ = SecRandomCopyBytes(kSecRandomDefault, bytes.count, &bytes)
      secret = Data(bytes).base64EncodedString()
        .replacingOccurrences(of: "+", with: "-")
        .replacingOccurrences(of: "/", with: "_")
        .replacingOccurrences(of: "=", with: "")
      defaults.set(secret, forKey: "osmium_device_secret")
    }

    let savedName = defaults.string(forKey: "osmium_device_name")?.trimmingCharacters(in: .whitespacesAndNewlines)
    let name = (savedName?.isEmpty == false ? savedName! : nil)
      ?? Host.current().localizedName
      ?? ProcessInfo.processInfo.hostName
    if defaults.string(forKey: "osmium_device_name") == nil {
      defaults.set(name, forKey: "osmium_device_name")
    }
    return DeviceIdentity(id: id, name: name, secret: secret)
  }
}

private enum FlutterKeychain {
  static func read() throws -> [String: Any]? {
    var query: [CFString: Any] = [
      kSecClass: kSecClassGenericPassword,
      kSecAttrAccount: accountSessionKey,
      kSecAttrService: flutterSecureStorageService,
      kSecAttrAccessible: kSecAttrAccessibleWhenUnlocked,
      kSecAttrSynchronizable: false,
      kSecUseDataProtectionKeychain: false,
      kSecReturnData: true,
      kSecMatchLimit: kSecMatchLimitOne,
    ]
    var item: CFTypeRef?
    let status = SecItemCopyMatching(query as CFDictionary, &item)
    if status == errSecItemNotFound { return nil }
    guard status == errSecSuccess else { throw CLIError.message("keychain_read_failed (\(status))") }
    guard let data = item as? Data,
          let value = try JSONSerialization.jsonObject(with: data) as? [String: Any]
    else { throw CLIError.message("invalid_account_vault") }
    return value
  }

  static func write(_ value: [String: Any]) throws {
    let data = try JSONSerialization.data(withJSONObject: value, options: [.sortedKeys])
    let query: [CFString: Any] = [
      kSecClass: kSecClassGenericPassword,
      kSecAttrAccount: accountSessionKey,
      kSecAttrService: flutterSecureStorageService,
      kSecAttrAccessible: kSecAttrAccessibleWhenUnlocked,
      kSecAttrSynchronizable: false,
      kSecUseDataProtectionKeychain: false,
    ]
    let updateStatus = SecItemUpdate(query as CFDictionary, [kSecValueData: data] as CFDictionary)
    if updateStatus == errSecSuccess { return }
    guard updateStatus == errSecItemNotFound else {
      throw CLIError.message("keychain_write_failed (\(updateStatus))")
    }
    var add = query
    add[kSecAttrAccessible] = kSecAttrAccessibleWhenUnlocked
    add[kSecValueData] = data
    let addStatus = SecItemAdd(add as CFDictionary, nil)
    guard addStatus == errSecSuccess else { throw CLIError.message("keychain_write_failed (\(addStatus))") }
  }
}

private struct HTTPResponse {
  let status: Int
  let body: [String: Any]
}

private final class APIClient {
  let baseURL: URL
  let session: URLSession

  init() throws {
    let raw = ProcessInfo.processInfo.environment["OSMIUM_API_BASE_URL"] ?? defaultAPIBaseURL
    guard let url = URL(string: raw.trimmingCharacters(in: CharacterSet(charactersIn: "/"))) else {
      throw CLIError.message("invalid_api_base_url")
    }
    guard url.scheme?.lowercased() == "https", url.host != nil, url.user == nil,
          url.query == nil, url.fragment == nil else {
      throw CLIError.message("api_base_url_must_be_https")
    }
    baseURL = url
    let configuration = URLSessionConfiguration.ephemeral
    configuration.timeoutIntervalForRequest = 20
    configuration.timeoutIntervalForResource = 30
    session = URLSession(configuration: configuration)
  }

  func post(_ path: String, body: [String: Any]) throws -> HTTPResponse {
    let url = baseURL.appendingPathComponent(path.trimmingCharacters(in: CharacterSet(charactersIn: "/")))
    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")
    request.setValue("Osmium-Mac/\(clientVersion)", forHTTPHeaderField: "User-Agent")
    request.setValue(clientVersion, forHTTPHeaderField: "X-Client-Version")
    request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])

    let semaphore = DispatchSemaphore(value: 0)
    var result: Result<HTTPResponse, Error> = .failure(CLIError.message("network_request_failed"))
    let task = session.dataTask(with: request) { data, response, error in
      defer { semaphore.signal() }
      if let error {
        result = .failure(error)
        return
      }
      guard let http = response as? HTTPURLResponse, let data,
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
    emit(["ok": false, "error": error.text])
    exit(EXIT_FAILURE)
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
  static func main() {
    let arguments = Array(CommandLine.arguments.dropFirst())
    let output = Output(json: arguments.contains("--json"))
    do {
      guard arguments.count >= 2, arguments[0] == "account" else {
        throw CLIError.usage("usage: osmium-cli account login-key --key-stdin --code-stdin --json | account whoami --json")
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
      output.failure(.message(error.localizedDescription))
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
    guard arguments.contains("--key-stdin"), arguments.contains("--code-stdin") else {
      throw CLIError.usage("account login-key requires --key-stdin and --code-stdin")
    }
    let lines = String(data: FileHandle.standardInput.readDataToEndOfFile(), encoding: .utf8)?
      .split(whereSeparator: \.isNewline).map(String.init) ?? []
    guard let key = lines.first?.trimmingCharacters(in: .whitespacesAndNewlines), !key.isEmpty else {
      throw CLIError.message("missing_login_key")
    }
    let code = lines.dropFirst().first?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    let api = try APIClient()
    let identity = DeviceIdentity.loadOrCreate()
    let initial = try api.post("/api/auth/login/key", body: [
      "login_key": key,
      "device_id": identity.id,
      "device_name": identity.name,
      "os_version": "macOS \(ProcessInfo.processInfo.operatingSystemVersionString)",
      "device_secret": identity.secret,
    ])
    var envelope = initial.body
    let initialCode = (envelope["code"] as? NSNumber)?.intValue ?? 0
    if initialCode == 102 {
      guard !code.isEmpty,
            let challenge = envelope["data"] as? [String: Any],
            let twoFaToken = challenge["two_fa_token"] as? String, !twoFaToken.isEmpty else {
        throw CLIError.message("two_factor_code_required")
      }
      envelope = try api.post("/api/auth/login/2fa/verify", body: [
        "two_fa_token": twoFaToken,
        "code": code,
      ]).body
    }
    guard envelope["ok"] as? Bool == true,
          var data = envelope["data"] as? [String: Any],
          let userID = data["user_id"] as? String, !userID.isEmpty,
          let stoken = data["stoken"] as? String, !stoken.isEmpty,
          let ltoken = data["ltoken"] as? String, !ltoken.isEmpty else {
      let message = (envelope["message"] as? String)?.trimmingCharacters(in: .whitespacesAndNewlines)
      throw CLIError.message(message?.isEmpty == false ? message! : "login_failed")
    }
    let now = Int(Date().timeIntervalSince1970)
    if let seconds = (data["stoken_expires_in"] as? NSNumber)?.intValue, seconds > 0 {
      data["stoken_expires_at"] = now + seconds
    }
    if let seconds = (data["ltoken_expires_in"] as? NSNumber)?.intValue, seconds > 0 {
      data["ltoken_expires_at"] = now + seconds
    }
    data["_account_service"] = api.baseURL.absoluteString
    var root = try FlutterKeychain.read() ?? [:]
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
