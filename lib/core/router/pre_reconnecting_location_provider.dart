import 'dart:async' show unawaited;

import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_route.dart';
import 'package:fluxer_app/core/router/app_location_persistence.dart';
import 'package:fluxer_app/core/router/community_home.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show authStateProvider, currentUserIdProvider;
import 'package:fluxer_app/core/router/pending_app_location.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pre_reconnecting_location_provider.g.dart';

String _locationFromPathAndQuery(String path, String query) {
  if (query.isEmpty) {
    return path;
  }
  return '$path?$query';
}

@Riverpod(keepAlive: true)
class PreReconnectingLocation extends _$PreReconnectingLocation {
  @override
  String? build() => null;

  // Independent of the reconnect route, which is cleared on sign-out.
  ({String userId, String channelId})? _expiredDm;

  // The router depends on account state. Reading it during sign-out
  // would create a circular dependency before credentials are cleared.
  String _activePath = '';

  void observePath(String path) {
    _activePath = path;
  }

  void rememberCurrentDmOnExpiry(String userId) {
    rememberExpiredDm(userId, _activePath);
    _activePath = '';
  }

  void rememberExpiredDm(String userId, String path) {
    final String candidate = path == '/reconnecting' || path == '/loading'
        ? (state ?? '').split('?').first
        : path;
    final String? id = RegExp(
      r'^/channels/@me/([1-9][0-9]{0,18})$',
    ).firstMatch(candidate)?.group(1);
    _expiredDm = userId.isEmpty || id == null
        ? null
        : (userId: userId, channelId: id);
  }

  void clear() {
    state = null;
  }

  void remember({required String path, required String query}) {
    final String location = _locationFromPathAndQuery(path, query);
    if (!isRestorableAppLocation(location)) {
      return;
    }
    state = location;
  }

  Future<String?> resolveForActiveAccount(
    FluxerDatabase db, {
    required bool launch,
    PendingAppLocation? pending,
  }) async {
    final userId = ref.read(currentUserIdProvider);
    final location = await takeOrRestore(
      db,
      currentUserId: userId,
      launch: launch,
      pending: pending,
      preferredPath: currentAccountPendingNavigationPath(
        pending: ref.read(pendingPushNotificationPathProvider),
        currentUserId: userId,
      ),
    );
    // A redirect can finish after sign-out or an account switch.
    if (!ref.mounted ||
        !ref.read(authStateProvider) ||
        ref.read(currentUserIdProvider) != userId) {
      return null;
    }
    return location;
  }

  Future<String> takeOrRestore(
    FluxerDatabase db, {
    required String? currentUserId,
    PendingAppLocation? pending,
    String? preferredPath,
    bool launch = false,
  }) async {
    // A newer tap can target the same path, even on a different account.
    final queued = preferredPath == null
        ? null
        : ref.read(pendingPushNotificationPathProvider);
    final PendingAppLocation pendingLocation =
        pending ?? PendingAppLocation.instance;
    final expired = _expiredDm;
    _expiredDm = null;
    final String? saved = state;
    if (saved != null) {
      unawaited(
        Future<void>(() {
          if (!ref.mounted || state != saved) {
            return;
          }
          state = null;
        }),
      );
    }
    final String? pendingPath = await pendingLocation.take();
    if (saved == null && pendingPath != null && pendingPath.isNotEmpty) {
      await clearPersistedLocation(db, pendingPath);
    }
    final String? preferred =
        preferredPath != null && isRestorableAppLocation(preferredPath)
        ? preferredPath
        : null;
    final String location;
    if (launch && preferred == null && saved == null) {
      // Only reopen a conversation still present in the signed-in account.
      if (expired != null &&
          expired.userId == currentUserId &&
          await db.dmChannelDao.getDmChannelById(expired.channelId) != null) {
        location = '/channels/@me/${expired.channelId}';
      } else {
        location = await communityHome(db, currentUserId);
      }
    } else {
      location = await restoreAppLocation(
        db: db,
        currentUserId: currentUserId,
        inMemory: preferred ?? saved,
      );
    }
    // A cached launch opens before READY, so a target the cache doesn't know
    // yet (a new DM, a just-joined channel) stays pending for the READY flush.
    if (preferred != null &&
        queued != null &&
        queued.path == preferred &&
        ref.mounted &&
        identical(queued, ref.read(pendingPushNotificationPathProvider)) &&
        (location == preferred || ref.read(gatewayReadyProvider))) {
      ref.read(pendingPushNotificationPathProvider.notifier).clear();
    }
    await pendingLocation.mark(location);
    return location;
  }
}
