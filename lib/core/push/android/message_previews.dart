import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _key = 'openpak.android.messagePreviews';

// Background delivery can run in a different Flutter engine.
Future<bool> androidMessagePreviewsEnabled() async {
  try {
    return await SharedPreferencesAsync().getBool(_key) ?? false;
  } on Object {
    return false;
  }
}

Future<void> saveAndroidMessagePreviews(bool enabled) =>
    SharedPreferencesAsync().setBool(_key, enabled);

Map<String, String> privateNotificationRoute(
  Map<String, String> payload,
  String messageId,
) => <String, String>{
  for (final key in const [
    'channel_id',
    'parent_id',
    'guild_id',
    'target_user_id',
    'notif_type_id',
  ])
    if (payload[key] case final String value) key: value,
  'message_id': messageId,
  kLocalNotificationMessageIdKey: messageId,
};
