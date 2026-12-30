import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_service.dart';
import 'package:fluxer_app/core/badge/push_badge_count_parser.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';

final class PushNotificationClear {
  PushNotificationClear._();

  static const MethodChannel _androidChannel = MethodChannel(
    'fluxer_app/android_notifications',
  );
  static const MethodChannel _appleChannel = MethodChannel(
    'fluxer_app/apple_push',
  );

  static final Map<(String?, String), String> _androidClearedThrough = {};

  static Future<void> handleClearPayload(Map<String, String> payload) async {
    final String? channelId = resolvePushChannelId(payload);
    if (channelId != null) {
      await cancelForChannel(
        channelId,
        upToMessageId: _nonEmpty(payload['message_id']),
        userId: _nonEmpty(payload['target_user_id']),
      );
    }
    final int? badgeCount = parsePushBadgeCount(payload);
    if (badgeCount != null) {
      await AppIconBadgeService.update(badgeCount);
    }
  }

  static Future<void> cancelForChannel(
    String channelId, {
    String? userId,
    String? upToMessageId,
  }) async {
    if (channelId.isEmpty) {
      return;
    }
    final String? readThrough = _nonEmpty(upToMessageId);
    if (Platform.isAndroid) {
      final key = (userId, channelId);
      if (readThrough == null) {
        _androidClearedThrough.remove(key);
      } else if (_androidClearIsCovered(key, readThrough)) {
        return;
      } else {
        _androidClearedThrough.remove(key);
        _androidClearedThrough[key] = readThrough;
        if (_androidClearedThrough.length > 512) {
          _androidClearedThrough.remove(_androidClearedThrough.keys.first);
        }
      }
    }
    await LocalPushNotifications().cancelForChannel(
      channelId,
      upToMessageId: readThrough,
      userId: userId,
    );
    // An unbounded native clear matches every account for the channel.
    // The local renderer already handled the account-specific group above.
    if (Platform.isAndroid && (userId == null || readThrough != null)) {
      await _cancelAndroidSystemNotifications(
        channelId,
        userId: userId,
        upToMessageId: readThrough,
      );
    }
    if (Platform.isIOS) {
      await _cancelIosDeliveredNotifications(
        channelId,
        upToMessageId: readThrough,
      );
    }
  }

  static Future<void> removeMessages(
    String channelId,
    List<String> messageIds,
  ) async {
    if (channelId.isEmpty || messageIds.isEmpty) {
      return;
    }
    if (Platform.isAndroid) {
      await LocalPushNotifications().removeMessagesForChannel(
        channelId,
        messageIds.toSet(),
      );
      await _invokeNotificationMethod(
        _androidChannel,
        'cancelMessages',
        channelId,
        messageIds,
      );
    }
    if (Platform.isIOS) {
      await _invokeNotificationMethod(
        _appleChannel,
        'removeDeliveredNotificationsForMessages',
        channelId,
        messageIds,
      );
    }
  }

  static Future<void> _invokeNotificationMethod(
    MethodChannel channel,
    String method,
    String channelId,
    List<String> messageIds,
  ) async {
    try {
      await channel.invokeMethod<Object?>(method, <String, Object>{
        'channelId': channelId,
        'messageIds': messageIds,
      });
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] $method failed: $e\n$st');
      }
    }
  }

  static bool _androidClearIsCovered(
    (String?, String) key,
    String readThrough,
  ) {
    final String? cleared = _androidClearedThrough[key];
    return cleared != null && pushMessageIsCoveredByAck(readThrough, cleared);
  }

  static Future<bool> isAckedOnAndroid(
    String? channelId,
    String? messageId,
    String? userId,
  ) async {
    if (channelId == null || messageId == null) {
      return false;
    }
    if (_androidClearIsCovered((userId, channelId), messageId)) {
      return true;
    }
    if (userId == null || userId.isEmpty) {
      return false;
    }
    // A background engine cannot see the foreground isolate's cache.
    try {
      return await _androidChannel.invokeMethod<bool>(
            'isMessageRead',
            <String, String>{
              'userId': userId,
              'channelId': channelId,
              'messageId': messageId,
            },
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  static Future<void> clearAllDelivered() async {
    _androidClearedThrough.clear();
    await LocalPushNotifications().cancelAll();
    if (Platform.isAndroid) {
      await _cancelAllAndroidSystemNotifications();
    }
    if (Platform.isIOS) {
      await _removeAllIosDeliveredNotifications();
    }
  }

  static Future<void> _cancelAllAndroidSystemNotifications() async {
    try {
      await _androidChannel.invokeMethod<Object?>('cancelAll');
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] Android cancelAll failed: $e\n$st');
      }
    }
  }

  static Future<void> _removeAllIosDeliveredNotifications() async {
    try {
      await _appleChannel.invokeMethod<Object?>(
        'removeAllDeliveredNotifications',
      );
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint(
          '[PushNotificationClear] iOS removeAllDelivered failed: $e\n$st',
        );
      }
    }
  }

  static Future<void> cancelForPayload(Map<String, String> payload) async {
    final String? channelId = resolvePushChannelId(payload);
    if (channelId != null) {
      await cancelForChannel(
        channelId,
        upToMessageId: _nonEmpty(payload['message_id']),
        userId: _nonEmpty(payload['target_user_id']),
      );
      return;
    }
    await LocalPushNotifications().cancelForPayload(payload);
  }

  static Future<void> _cancelAndroidSystemNotifications(
    String channelId, {
    String? userId,
    String? upToMessageId,
  }) async {
    try {
      await _androidChannel.invokeMethod<Object?>(
        'cancelForChannel',
        <String, String>{
          'channelId': channelId,
          'userId': ?userId,
          'messageId': ?upToMessageId,
        },
      );
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] Android cancel failed: $e\n$st');
      }
    }
  }

  static Future<void> _cancelIosDeliveredNotifications(
    String channelId, {
    String? upToMessageId,
  }) async {
    try {
      await _appleChannel.invokeMethod<Object?>(
        'removeDeliveredNotificationsForChannel',
        <String, String>{'channelId': channelId, 'messageId': ?upToMessageId},
      );
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] iOS cancel failed: $e\n$st');
      }
    }
  }
}

String? _nonEmpty(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return value;
}
