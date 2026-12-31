import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/message_previews.dart';
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/core/push/unified_push/message_mapper.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:unifiedpush/unifiedpush.dart' as up;

void main() {
  test('Android preview settings are translated for all OpenPak languages', () {
    final english = lookupFluxerLocalizations(const Locale('en'));
    for (final tag in 'de es fr it ja ko nl pl pt ru'.split(' ')) {
      final strings = lookupFluxerLocalizations(Locale(tag));
      expect(
        strings.openPakMessagePreviews,
        isNot(english.openPakMessagePreviews),
        reason: tag,
      );
      expect(
        strings.openPakMessagePreviewsHint,
        isNot(english.openPakMessagePreviewsHint),
        reason: tag,
      );
      expect(
        strings.openPakMessagePreviewsError,
        isNot(english.openPakMessagePreviewsError),
        reason: tag,
      );
    }
  });

  for (final previews in [false, true]) {
    test('DM tap retains account and message with previews $previews', () {
      const envelope = {
        'web_push': 8030,
        'notification': {
          'title': 'Sender',
          'body': 'Private text',
          'data': {
            'target_user_id': '10',
            'channel_id': '42',
            'message_id': '125',
            'guild_id': null,
            'url': '/channels/@me/42/125',
            'author_name': 'Sender',
            'content': 'Private text',
          },
        },
      };
      final raw = Uint8List.fromList(utf8.encode(jsonEncode(envelope)));
      final mapped = mapUnifiedPushMessage(up.PushMessage(raw, true));
      final payload = previews
          ? mapped.payload
          : privateNotificationRoute(mapped.payload, '125');
      if (!previews) {
        expect(payload.containsKey('url'), isFalse);
        expect(jsonEncode(payload), isNot(contains('Private text')));
        expect(jsonEncode(payload), isNot(contains('Sender')));
      }
      final tap = normalizePushTapPayload(payload);
      expect(tap['target_user_id'], '10');
      expect(resolvePushNotificationPath(tap), '/channels/@me/42/125');
    });
  }
}
