import 'package:shared_preferences/shared_preferences.dart';

const String pushRelayConsentGrantedKey = 'push_relay_consent_granted';

// Background delivery runs in a separate isolate. Read the same Android
// preferences as Settings and refresh the isolate's cached copy each time.
Future<bool> hasStoredGoogleAlertConsent() async {
  try {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.reload();
    return preferences.getBool(pushRelayConsentGrantedKey) ?? false;
  } on Object {
    return false;
  }
}
