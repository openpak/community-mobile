/// Community has one operator. Never send account data to user-entered servers.
// ignore: avoid_classes_with_only_static_members
abstract final class OpenPakPolicy {
  static const host = 'community.openpak.org';
  static const origin = 'https://$host';
  static const api = '$origin/api/v1';
  static const gateway = 'wss://$host/gateway';

  static bool acceptsApi(String value) {
    final uri = Uri.tryParse(value);
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host == host &&
        uri.port == 443 &&
        uri.userInfo.isEmpty &&
        !uri.hasQuery &&
        !uri.hasFragment &&
        const {
          '',
          '/',
          '/api',
          '/api/',
          '/api/v1',
          '/api/v1/',
        }.contains(uri.path);
  }

  static String requireApi(String value) {
    if (!acceptsApi(value)) {
      throw const FormatException('Unexpected OpenPak Community API');
    }
    return value;
  }

  static bool acceptsAuthorization(String value) {
    final uri = Uri.tryParse(value);
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host == 'openpak.org' &&
        uri.port == 443 &&
        uri.userInfo.isEmpty &&
        !uri.hasFragment &&
        uri.path == '/account/oidc/authorize' &&
        uri.queryParametersAll.length == 8 &&
        uri.queryParametersAll.values.every((values) => values.length == 1) &&
        uri.queryParameters['response_type'] == 'code' &&
        uri.queryParameters['scope'] == 'openid profile' &&
        (uri.queryParameters['nonce']?.isNotEmpty ?? false) &&
        uri.queryParameters['client_id'] == 'fluxer' &&
        uri.queryParameters['redirect_uri'] == '$origin/auth/sso/callback' &&
        uri.queryParameters['code_challenge_method'] == 'S256' &&
        RegExp(
          r'^[A-Za-z0-9_-]{43}$',
        ).hasMatch(uri.queryParameters['code_challenge'] ?? '') &&
        (uri.queryParameters['state']?.isNotEmpty ?? false);
  }

  static void check(String apiUrl, String gatewayUrl) {
    if (!acceptsApi(apiUrl) || gatewayUrl != gateway) {
      throw const FormatException('Unexpected OpenPak Community endpoints');
    }
  }
}
