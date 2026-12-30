import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/fcm/registration_consent.dart';
import 'package:fluxer_app/core/push/relay_consent/relay_consent_prompt_provider.dart';
import 'package:fluxer_app/core/push/relay_consent/relay_consent_provider.dart';
import 'package:fluxer_app/core/push/web_push/web_push_relay.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('Google registration', () {
    late ProviderContainer container;
    late PushRelayConsent consent;
    setUp(() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      container = ProviderContainer();
      addTearDown(container.dispose);
      consent = container.read(pushRelayConsentProvider.notifier);
      await consent.ensureLoaded();
    });
    Future<bool> check(Future<bool> Function() permission) {
      final probe = FutureProvider<bool>(
        (ref) => canRequestGoogleToken(
          ref,
          userId: 'a',
          sameSession: () => true,
          permission: permission,
        ),
      );
      return container.read(probe.future);
    }

    test('asks before permission or token retrieval', () async {
      expect(await check(() async => fail('premature permission')), isFalse);
      expect(container.read(pushRelayConsentPromptProvider), isTrue);
    });
    test('decline suppresses further prompts', () async {
      await consent.decline(<String>{'a'});
      expect(await check(() async => fail('unexpected permission')), isFalse);
      expect(container.read(pushRelayConsentPromptProvider), isFalse);
    });
    test('requires both device permission and current consent', () async {
      await consent.grant();
      expect(await check(() async => false), isFalse);
      expect(await check(() async => true), isTrue);
      expect(
        await check(() async {
          await consent.revoke(userIds: <String>{'a'});
          return true;
        }),
        isFalse,
      );
    });
  });

  final String first = fcmRelayUrl(appId: 'stable', deviceToken: 'one');
  final String next = fcmRelayUrl(appId: 'stable', deviceToken: 'two');
  setUp(() => FlutterSecureStorage.setMockInitialValues(<String, String>{}));

  test('cleanup after a restart only uses the correct account', () async {
    final store = FcmRegistrationStore();
    expect(await store.read('a'), isNull);
    expect(await store.remember('a', first), isTrue);
    expect(await store.remember('b', first), isTrue);
    final reopened = FcmRegistrationStore();
    expect(await reopened.read('a'), first);
    await reopened.forget('a', first);
    expect(await reopened.read('a'), isNull);
    expect(await reopened.read('b'), first);
  });

  test('late removal does not erase a replacement registration', () async {
    final store = FcmRegistrationStore();
    await store.remember('a', first);
    await store.remember('a', next);
    await store.forget('a', first);
    expect(await store.read('a'), next);
  });

  test('rejects empty identities and other relay origins', () async {
    final store = FcmRegistrationStore();
    expect(await store.remember('', first), isFalse);
    expect(
      await store.remember(
        'a',
        'https://push.fluxer.com/relay/v1/fcm/stable/id',
      ),
      isFalse,
    );
    expect(await store.read('a'), isNull);
  });
}
