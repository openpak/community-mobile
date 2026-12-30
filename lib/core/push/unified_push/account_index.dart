import 'package:fluxer_app/core/instance/openpak_policy.dart';
import 'package:fluxer_app/core/push/unified_push/instance_id.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';

// A distributor registration is shared by accounts on one server. Delivery
// can race logout, so check the current local sessions on every receipt.
Future<bool> hasUnifiedPushRecipient({
  required String instanceId,
  required String? targetUserId,
  required AuthTokenStorage storage,
}) async {
  if (instanceId.isEmpty || targetUserId == null || targetUserId.isEmpty) {
    return false;
  }
  try {
    final List<({String userId, String apiBaseUrl})> accounts = await storage
        .readAccountApiBases();
    return accounts.any(
      (account) =>
          account.userId == targetUserId &&
          OpenPakPolicy.acceptsApi(account.apiBaseUrl) &&
          unifiedPushInstanceIdForApiBase(account.apiBaseUrl) == instanceId,
    );
  } on Object {
    // Background storage can be unavailable while the device is locked.
    return false;
  }
}
