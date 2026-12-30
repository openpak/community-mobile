import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/conversation/history.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/android/message_previews.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/core/push/push_message.dart';
import 'package:fluxer_app/core/router/route_names.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('private forum alert keeps account and destination only', () {
    final route = privateNotificationRoute(const {
      'channel_id': '2',
      'guild_id': '3',
      'parent_id': '4',
      'target_user_id': '5',
      'notif_type_id': '9',
      'author_id': 'private',
      'url': 'private',
      'body': 'private',
      'token': 'private',
    }, '6');
    expect(route.values, isNot(contains('private')));
    expect(route['target_user_id'], '5');
    expect(
      resolvePushNotificationPath(route),
      RoutePaths.guildChannelMessage('3', '2', '6'),
    );
  });

  test(
    'unavailable preferences hide DM content in Android and history',
    () async {
      AndroidFlutterLocalNotificationsPlugin.registerWith();
      expect(await androidMessagePreviewsEnabled(), isFalse);
      final root = await Directory.systemTemp.createTemp('preview_test');
      AndroidPushConversationHistoryStore.testRoot = root;
      const channel = MethodChannel(
        'dexterous.com/flutter/local_notifications',
      );
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final shows = <Map<Object?, Object?>>[];
      bool? allowed = true;
      bool unavailable = false;
      bool revokeDuringDelivery = false;
      int activeRequests = 0;
      int cancellations = 0;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'initialize') {
          return true;
        }
        if (call.method == 'areNotificationsEnabled') {
          if (unavailable) {
            throw PlatformException(code: 'unavailable');
          }
          return allowed;
        }
        if (call.method == 'getActiveNotifications') {
          activeRequests++;
          if (revokeDuringDelivery) {
            allowed = false;
          }
          return <Object?>[];
        }
        if (call.method == 'cancel') {
          cancellations++;
        }
        if (call.method == 'show') {
          shows.add(call.arguments as Map<Object?, Object?>);
        }
        return null;
      });
      addTearDown(() async {
        messenger.setMockMethodCallHandler(channel, null);
        AndroidPushConversationHistoryStore.testRoot = null;
        await root.delete(recursive: true);
      });
      const native = MethodChannel('fluxer_app/android_notifications');
      messenger.setMockMethodCallHandler(native, (call) async {
        if (call.method != 'isMessageRead') {
          return null;
        }
        final args = call.arguments as Map<Object?, Object?>;
        return args['userId'] == '99' &&
            args['channelId'] == '42' &&
            args['messageId'] == '122';
      });
      addTearDown(() => messenger.setMockMethodCallHandler(native, null));
      const blocked = PushMessage(
        id: '121',
        title: 'test',
        body: 'blocked',
        payload: {
          'channel_id': '42',
          'guild_id': '@me',
          'message_id': '121',
          'target_user_id': '99',
        },
      );
      final file = File('${root.path}/push_conversation_history.json');
      for (final permission in [false, null, true]) {
        allowed = permission;
        unavailable = permission ?? false;
        await LocalPushNotifications().showPushMessage(blocked);
        expect(activeRequests, 0);
        expect(shows, isEmpty);
        expect(file.existsSync(), isFalse);
      }
      unavailable = false;
      revokeDuringDelivery = true;
      await LocalPushNotifications().showPushMessage(blocked);
      expect(activeRequests, 1);
      expect(shows, isEmpty);
      if (file.existsSync()) {
        expect(await file.readAsString(), isNot(contains('121')));
      }
      revokeDuringDelivery = false;
      allowed = true;
      await LocalPushNotifications().showPushMessage(
        const PushMessage(
          id: '122',
          title: 'already read',
          body: 'delayed',
          payload: {
            'channel_id': '42',
            'guild_id': '@me',
            'message_id': '122',
            'target_user_id': '99',
          },
        ),
      );
      expect(shows, isEmpty, reason: 'Another engine acknowledged this DM');
      await LocalPushNotifications().showPushMessage(
        const PushMessage(
          id: '123',
          title: 'private sender',
          body: 'private body',
          payload: {
            'channel_id': '42',
            'guild_id': '@me',
            'message_id': '123',
            'target_user_id': '99',
            'author_id': 'private author',
            'avatar_url': 'private image',
            'channel_name': 'private name',
          },
        ),
      );
      final show = shows.single;
      expect(show.toString(), isNot(contains('private')));
      expect(show['title'], 'OpenPak Community');
      final route =
          (jsonDecode(show['payload']! as String) as Map<String, dynamic>)
              .cast<String, String>();
      expect(route['target_user_id'], '99');
      expect(
        resolvePushNotificationPath(route),
        RoutePaths.dmChannelMessage('42', '123'),
      );
      final history = await File(
        '${root.path}/push_conversation_history.json',
      ).readAsString();
      expect(history, contains('123'));
      expect(history, isNot(contains('private')));
      await PushNotificationClear.handleClearPayload(const {
        'channel_id': '42',
        'target_user_id': '100',
        'message_id': '124',
      });
      expect(cancellations, 0);
      expect(shows, hasLength(1));
      expect(await file.readAsString(), history);
      allowed = false;
      await PushNotificationClear.handleClearPayload(const {
        'channel_id': '42',
        'target_user_id': '99',
        'message_id': '123',
      });
      expect(cancellations, 1);
      expect(
        await AndroidPushConversationHistoryStore.readState('channel:42'),
        isNull,
      );
    },
  );
}
