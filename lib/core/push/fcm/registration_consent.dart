import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluxer_app/core/push/relay_consent/relay_consent_prompt_provider.dart';
import 'package:fluxer_app/core/push/relay_consent/relay_consent_provider.dart';
import 'package:fluxer_app/core/push/web_push/web_push_relay.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// No relay URL is needed to ask for consent. Creating one would require
/// requesting a Firebase token before the player has answered.
Future<bool> canRequestGoogleToken(
  Ref ref, {
  required String userId,
  required bool Function() sameSession,
  required Future<bool> Function() permission,
}) async {
  final consent = ref.read(pushRelayConsentProvider.notifier);
  await consent.ensureLoaded();
  if (!sameSession()) {
    return false;
  }
  if (!ref.read(pushRelayConsentProvider)) {
    if (!consent.hasDeclined(userId)) {
      ref
          .read(pushRelayConsentPromptProvider.notifier)
          .requestPrompt(userId: userId);
    }
    return false;
  }
  return await permission() &&
      sameSession() &&
      ref.read(pushRelayConsentProvider);
}

/// Keep the last attempted registration for cleanup after a restart.
/// Requesting a fresh Firebase token on sign-out can create a new device ID.
class FcmRegistrationStore {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: false),
  );

  String _key(String userId) => 'community_fcm_endpoint_$userId';

  bool _valid(String endpoint) =>
      endpoint.startsWith('https://$kCommunityFcmHost/') &&
      isFluxerPushRelayUrl(endpoint);

  Future<bool> remember(String userId, String endpoint) async {
    if (userId.isEmpty || !_valid(endpoint)) {
      return false;
    }
    try {
      await _storage.write(key: _key(userId), value: endpoint);
      return true;
    } on Object {
      return false;
    }
  }

  Future<String?> read(String userId) async {
    try {
      final String? endpoint = await _storage.read(key: _key(userId));
      return endpoint != null && _valid(endpoint) ? endpoint : null;
    } on Object {
      return null;
    }
  }

  Future<void> forget(String userId, String endpoint) async {
    if (await read(userId) != endpoint) {
      return;
    }
    try {
      await _storage.delete(key: _key(userId));
    } on Object {
      // The server already removed the endpoint. A later cleanup is safe.
    }
  }
}
