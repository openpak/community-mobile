import 'package:fluxer_app/core/build/push_provider_guard.dart';

// The self-hosted sender consumes this URL in process. An unmapped
// registration must never forward a device token to a public relay.
const String kCommunityFcmHost = 'push.openpak.invalid';
const String kCommunityFcmDescription =
    'OpenPak uses Google to deliver encrypted alerts to this device. You can turn them off in Notifications.';

const String kPushRelayOrigin = 'https://apple-push.openpak.invalid';

String pushRelaySettingLabel(String label) =>
    PushProviderGuard.isFirebaseMessaging
    ? label.replaceAll('Fluxer', 'OpenPak')
    : label;

String get pushRelayNoticeUrl => PushProviderGuard.isFirebaseMessaging
    ? 'https://docs.openpak.org/players/account/#google-alerts-in-community'
    : 'https://docs.openpak.org/players/account/#community-support-and-notifications';

String fcmRelayUrl({required String appId, required String deviceToken}) {
  return 'https://$kCommunityFcmHost/relay/v1/fcm/${_segment(appId)}/${_segment(deviceToken)}';
}

String apnsRelayUrl({
  required String appId,
  required String environment,
  required String deviceTokenHex,
}) {
  return '$kPushRelayOrigin/relay/v1/apns/'
      '${_segment(appId)}/${_segment(environment)}/${_segment(deviceTokenHex)}';
}

String apnsVoipRelayUrl({
  required String appId,
  required String environment,
  required String deviceTokenHex,
}) {
  return '$kPushRelayOrigin/relay/v1/apns-voip/'
      '${_segment(appId)}/${_segment(environment)}/${_segment(deviceTokenHex)}';
}

bool isFluxerPushRelayUrl(String token) {
  final Uri? parsed = Uri.tryParse(token);
  if (parsed == null) {
    return false;
  }
  if (parsed.userInfo.isNotEmpty || parsed.hasQuery || parsed.hasFragment) {
    return false;
  }
  if (parsed.host == kCommunityFcmHost) {
    final parts = parsed.pathSegments;
    return parsed.scheme == 'https' &&
        parsed.port == 443 &&
        parts.length == 5 &&
        parts[0] == 'relay' &&
        parts[1] == 'v1' &&
        parts[2] == 'fcm' &&
        parts[3].isNotEmpty &&
        parts[4].isNotEmpty;
  }
  final Uri origin = Uri.parse(kPushRelayOrigin);
  if (parsed.scheme != origin.scheme || parsed.host != origin.host) {
    return false;
  }
  if (parsed.hasPort && parsed.port != origin.port) {
    return false;
  }
  final List<String> segments = parsed.pathSegments;
  if (segments.length < 3) {
    return false;
  }
  if (segments[0] != 'relay' || segments[1] != 'v1') {
    return false;
  }
  return segments[2] == 'fcm' ||
      segments[2] == 'apns' ||
      segments[2] == 'apns-voip';
}

String _segment(String value) => Uri.encodeComponent(value);

const String kPushRelayProviderApple = 'Apple';
const String kPushRelayProviderGoogle = 'Google';

String pushRelayProviderName({required bool isApple}) =>
    isApple ? kPushRelayProviderApple : kPushRelayProviderGoogle;
