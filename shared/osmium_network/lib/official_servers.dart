enum NetworkRegion { mainland, hongKongMacau, taiwan, other, unknown }

abstract final class OfficialServers {
  static const optimized = 'https://api.osmium.org.cn';
  static const international = 'https://api.osmiumremote.org';
  static const endpoints = [optimized, international];

  static String? official(String? address) {
    if (address == null) return null;
    final value = address.trim().toLowerCase();
    for (final endpoint in endpoints) {
      if (value == endpoint ||
          value == '$endpoint/' ||
          value == '$endpoint:443' ||
          value == '$endpoint:443/') {
        return endpoint;
      }
    }
    return null;
  }

  static bool isOfficial(String? address) => official(address) != null;

  static bool allowedOrigin(Uri url) {
    if ((!url.isScheme('https') && !url.isScheme('http')) || url.host.isEmpty ||
        url.userInfo.isNotEmpty || url.port < 1 || url.port > 65535) return false;
    final host = url.host.toLowerCase().replaceFirst(RegExp(r'\.+$'), '');
    if (host != 'api.osmium.org.cn' && host != 'api.osmiumremote.org') return true;
    return url.isScheme('https') && url.port == 443 && url.host == host;
  }

  static String? normalizeInput(String address) {
    var input = address.trim();
    if (input.isEmpty || input.length > 256 || RegExp(r'[\s\x00-\x1F\x7F@\\?#%]').hasMatch(input)) {
      return null;
    }
    if (!input.contains('://')) input = 'https://$input';
    if (!RegExp(r'^https?://', caseSensitive: false).hasMatch(input)) return null;
    if (input.endsWith('/')) input = input.substring(0, input.length - 1);
    final start = input.indexOf('://') + 3;
    if (input.length <= start || input.endsWith(':') || input.contains('/', start)) return null;
    final uri = Uri.tryParse(input);
    if (uri == null ||
        !allowedOrigin(uri) ||
        uri.path.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      return null;
    }
    return official(uri.origin) ?? uri.origin;
  }

  static bool sameService(String? first, String? second) =>
      first != null &&
      second != null &&
      (first == second || isOfficial(first) && isOfficial(second));

  static bool sameQrOrigin(Uri url, Uri server) =>
      url.isScheme('https') &&
      server.isScheme('https') &&
      url.userInfo.isEmpty &&
      server.userInfo.isEmpty &&
      !url.hasFragment &&
      sameService(url.origin, server.origin);
}
