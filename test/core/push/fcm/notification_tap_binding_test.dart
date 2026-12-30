import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/push_provider_guard.dart';
import 'package:fluxer_app/core/push/fcm/tap_binding_host.dart';
import 'package:fluxer_app/core/push/services/firebase_messaging_push_service.dart';

void main() {
  test('tap host matches the selected Android messaging provider', () {
    final FcmTapBindingHost host = FirebaseMessagingPushService.tapHost;
    expect(host is FcmTapBindingHostStub, !PushProviderGuard.isFirebaseMessaging);
    var callbackCount = 0;
    host
      ..setNotificationTapCallback((Map<String, String> payload) {
        callbackCount++;
      })
      ..setNotificationTapCallback(null);
    expect(callbackCount, 0);
  });
}
