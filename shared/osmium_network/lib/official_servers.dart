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

  static String? normalizeInput(String address) {
    var input = address.trim();
    if (input.isEmpty || input.length > 256 || RegExp(r'[\s\x00-\x1F\x7F@\\?#%]').hasMatch(input)) {
      return null;
    }
    if (!input.contains('://')) input = 'https://$input';
    if (!input.toLowerCase().startsWith('https://')) return null;
    if (input.endsWith('/')) input = input.substring(0, input.length - 1);
    if (input.length <= 8 || input.endsWith(':') || input.contains('/', 8)) return null;
    final uri = Uri.tryParse(input);
    if (uri == null ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.port < 1 ||
        uri.port > 65535 ||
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
