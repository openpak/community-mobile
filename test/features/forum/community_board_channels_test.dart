import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/community_ids.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/community_board.dart';
import 'package:fluxer_app/features/channels/presentation/sheets/create_channel_sheet.dart';

void main() {
  Channel channel({
    String id = '42',
    String guild = communityGuildId,
    String? topic,
    ChannelType type = ChannelType.guildForum,
  }) => Channel(
    id: id,
    guildId: guild,
    name: 'Renamed',
    topic: topic,
    type: type,
  );

  test(
    'desktop markers and original channels, with explicit topic taking precedence',
    () {
      expect(
        CommunityBoard.fromChannel(channel(id: communityCalendarId)),
        CommunityBoard.calendar,
      );
      expect(
        CommunityBoard.fromChannel(channel(id: communityGamesId)),
        CommunityBoard.games,
      );
      final marked = channel(
        id: communityGamesId,
        topic: '  [OpenPak: Calendar]\r\nRules here',
      );
      expect(CommunityBoard.fromChannel(marked), CommunityBoard.calendar);
      expect(CommunityBoard.guidelines(marked), 'Rules here');
      expect(CommunityBoard.guidelines(channel(topic: '[OpenPak: Games]')), '');
      expect(
        CommunityBoard.guidelines(
          channel(id: communityGamesId, topic: 'Old rules'),
        ),
        'Old rules',
      );
    },
  );

  test(
    'ordinary forums, media and other servers retain their own behavior',
    () {
      for (final c in [
        channel(topic: 'Rules\n[OpenPak: Games]'),
        channel(topic: '[OpenPak: Games] text'),
        channel(
          topic: '[OpenPak: Games]',
          guild: 'elsewhere',
          id: communityGamesId,
        ),
        channel(topic: '[OpenPak: Games]', type: ChannelType.guildMedia),
        channel(topic: 'Calendar'),
      ]) {
        expect(CommunityBoard.fromChannel(c), isNull);
        expect(CommunityBoard.guidelines(c), c.topic);
      }
      expect(CommunityBoard.options(null), isEmpty);
      expect(CommunityBoard.options('elsewhere'), isEmpty);
      expect(
        () => CommunityBoard.selection('elsewhere', -101),
        throwsArgumentError,
      );
      expect(
        () => CommunityBoard.selection(communityGuildId, -103),
        throwsArgumentError,
      );
    },
  );

  test(
    'creation uses standard forums, parent and private overwrites on the wire',
    () {
      for (final entry in {
        -101: '[OpenPak: Calendar]',
        -102: '[OpenPak: Games]',
        15: null,
      }.entries) {
        final request = CreateChannelSheet.buildRequest(
          name: 'test',
          selectedType: entry.key,
          url: '',
          guildId: communityGuildId,
          parentId: '99',
          overwrites: const [
            (id: communityGuildId, type: 0, allow: null, deny: '1024'),
          ],
        );
        final wire = jsonDecode(jsonEncode(request)) as Map<String, dynamic>;
        expect(wire['type'], 15);
        expect(wire['topic'], entry.value);
        expect(wire['parent_id'], '99');
        expect(wire['permission_overwrites'], [
          {'id': communityGuildId, 'type': 0, 'deny': '1024'},
        ]);
        if (entry.value != null) {
          expect(
            CommunityBoard.fromChannel(
              channel(topic: wire['topic'] as String),
            )?.picker,
            entry.key,
          );
        }
      }
    },
  );
}
