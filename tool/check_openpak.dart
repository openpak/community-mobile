import 'package:fluxer_app/core/instance/openpak_policy.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';

void main() {
  OpenPakPolicy.check(
    InstanceConstants.defaultApiBaseUrl,
    InstanceConstants.defaultGatewayUrl,
  );
  const host = OpenPakPolicy.host;
  for (final api in ['https://$host/api', 'https://$host/api/v1/']) {
    OpenPakPolicy.check(api, OpenPakPolicy.gateway);
  }
  for (final endpoint in [
    ('https://fluxer.com/api/v1', OpenPakPolicy.gateway),
    ('http://$host/api', OpenPakPolicy.gateway),
    ('https://$host:8443/api', OpenPakPolicy.gateway),
    ('https://test@$host/api', OpenPakPolicy.gateway),
    ('https://$host/api?instance=example', OpenPakPolicy.gateway),
    ('https://$host/api#fragment', OpenPakPolicy.gateway),
    ('https://$host.example/api', OpenPakPolicy.gateway),
    (OpenPakPolicy.api, 'wss://gateway.fluxer.com'),
    (OpenPakPolicy.api, 'ws://$host/gateway'),
  ]) {
    try {
      OpenPakPolicy.check(endpoint.$1, endpoint.$2);
    } on FormatException {
      continue;
    }
    throw StateError('Unexpected endpoint accepted');
  }
  const login =
      'https://openpak.org/account/oidc/authorize?state=test&client_id=fluxer&redirect_uri=https%3A%2F%2Fcommunity.openpak.org%2Fauth%2Fsso%2Fcallback&code_challenge_method=S256&code_challenge=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaA&nonce=test&scope=openid+profile&response_type=code';
  if (!OpenPakPolicy.acceptsAuthorization(login))
    throw StateError('Valid sign-in rejected');
  for (final bad in [
    login.replaceFirst('openpak.org', 'openpak.org.example'),
    login.replaceFirst('S256', 'plain'),
    login.replaceFirst('nonce=test', 'nonce='),
    login.replaceFirst('openid+profile', 'openid+email'),
    '$login&client_id=fluxer',
    '$login&state=second',
    login.replaceFirst('community.', 'other.'),
    login.replaceFirst('state=test', 'state='),
  ]) {
    if (OpenPakPolicy.acceptsAuthorization(bad))
      throw StateError('Invalid sign-in accepted');
  }
  print('OpenPak endpoint and sign-in policy checks passed');
}
