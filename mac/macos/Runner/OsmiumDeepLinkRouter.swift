import Cocoa
import FlutterMacOS

/// Delivers `osmium://` links to the Flutter engine while retaining links that
/// arrive before the engine has subscribed to the EventChannel.
///
/// AppKit can deliver an open-URL Apple event during application launch, before
/// `MainFlutterWindow.awakeFromNib` has registered the native plugin. Keeping
/// this small router outside the plugin makes cold-start and running-instance
/// delivery use the same path.
final class OsmiumDeepLinkRouter {
  static let shared = OsmiumDeepLinkRouter()
  static let maxPendingLinks = 16

  private var pending: [String] = []
  private var sinks: [UUID: FlutterEventSink] = [:]

  private init() {}

  func receive(_ url: URL) {
    let link = url.absoluteString
    guard link.utf8.count <= 4096, url.scheme?.lowercased() == "osmium",
          let host = url.host?.lowercased(), ["login", "qr-login", "oauth-done"].contains(host),
          url.user == nil, url.password == nil, url.port == nil, url.fragment == nil,
          let parts = URLComponents(url: url, resolvingAgainstBaseURL: false) else { return }
    let items = parts.queryItems ?? []
    let keys = Set(items.map { $0.name.lowercased() })
    guard keys.count == items.count,
          keys.isDisjoint(with: ["key", "login_key", "loginkey", "otp", "totp", "two_fa_token",
                                 "password", "device_secret", "stoken", "ltoken"]) else { return }
    if host == "login" {
      guard link.utf8.count <= 256, url.path.isEmpty || url.path == "/",
            keys == Set(["ticket", "state"]), !link.contains("%") else { return }
    }
    if sinks.isEmpty {
      if pending.count >= Self.maxPendingLinks {
        pending.removeFirst(pending.count - Self.maxPendingLinks + 1)
      }
      pending.append(link)
      return
    }
    for sink in sinks.values {
      sink(link)
    }
  }

  @discardableResult
  func takeInitial() -> String? {
    guard !pending.isEmpty else { return nil }
    return pending.removeFirst()
  }

  func addSink(_ sink: @escaping FlutterEventSink) -> UUID {
    let token = UUID()
    sinks[token] = sink
    let queued = pending
    pending.removeAll(keepingCapacity: true)
    for link in queued {
      sink(link)
    }
    return token
  }

  func removeSink(_ token: UUID) {
    sinks.removeValue(forKey: token)
  }
}

final class OsmiumDeepLinkStreamHandler: NSObject, FlutterStreamHandler {
  private var token: UUID?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    if let token {
      OsmiumDeepLinkRouter.shared.removeSink(token)
    }
    token = OsmiumDeepLinkRouter.shared.addSink(events)
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    if let token {
      OsmiumDeepLinkRouter.shared.removeSink(token)
      self.token = nil
    }
    return nil
  }

  deinit {
    if let token {
      OsmiumDeepLinkRouter.shared.removeSink(token)
    }
  }
}
