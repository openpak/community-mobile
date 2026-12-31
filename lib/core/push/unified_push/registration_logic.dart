bool shouldSkipMobilePushRegistration({
  required String currentUserId,
  required String? persistedUserId,
  required String? pushSubscriptionId,
  required String endpointUrl,
  required String encryptionKey,
  required String authSecret,
  required String? persistedEndpointUrl,
  required String? persistedEncryptionKey,
  required String? persistedAuthSecret,
}) {
  if (persistedUserId != currentUserId) {
    return false;
  }
  if (pushSubscriptionId == null || pushSubscriptionId.isEmpty) {
    return false;
  }
  return persistedEndpointUrl == endpointUrl &&
      persistedEncryptionKey == encryptionKey &&
      persistedAuthSecret == authSecret;
}

bool shouldDeletePriorUnifiedPushRegistration({
  required bool endpointRotated,
  required String? oldSubscriptionId,
  required String? oldEndpointUrl,
  required String newDeviceId,
}) {
  if (!endpointRotated) {
    return false;
  }
  if (oldSubscriptionId == null ||
      oldSubscriptionId.isEmpty ||
      oldEndpointUrl == null ||
      oldEndpointUrl.isEmpty) {
    return false;
  }
  return oldSubscriptionId != newDeviceId;
}

bool hasUnifiedPushEndpointRotated({
  required String endpointUrl,
  required String encryptionKey,
  required String authSecret,
  required String? persistedEndpointUrl,
  required String? persistedEncryptionKey,
  required String? persistedAuthSecret,
}) {
  if (persistedEndpointUrl == null || persistedEndpointUrl.isEmpty) {
    return false;
  }
  return persistedEndpointUrl != endpointUrl ||
      persistedEncryptionKey != encryptionKey ||
      persistedAuthSecret != authSecret;
}

// Native selection and address callbacks can finish after a sign-out or
// distributor replacement. Never use a cached endpoint as confirmation.
Future<bool> retrySelectedDistributor({
  required String distributor,
  required bool Function() current,
  required Future<String?> Function() selected,
  required Future<bool> Function() requestFresh,
}) async {
  Future<bool> stillSelected() async =>
      current() && await selected() == distributor && current();
  if (distributor.isEmpty || !await stillSelected()) return false;
  return await requestFresh() && await stillSelected();
}
