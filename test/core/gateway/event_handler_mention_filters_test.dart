import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/event_handler.dart';
import 'package:fluxer_app/core/gateway/message_mention_context_cache.dart';
import 'package:fluxer_app/core/permissions/channel_permission_resolver.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart' as channels;
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/services/message_notification_sfx_gate.dart';
import 'package:fluxer_app/features/notifications/providers/mention_filters_provider.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/constants.dart'
    show PermissionBits, ThreadPermissionBits;
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';

String _snowflakeForUtc(DateTime utc) {
  return ((utc.millisecondsSinceEpoch - 1420070400000) << 22).toString();
}

MessageResponseSchema _message({
  required String id,
  bool mentionEveryone = false,
  List<String> mentionRoles = const [],
  List<UserPartialResponse> mentions = const [],
}) => MessageResponseSchema(
  id: id,
  channelId: 'channel-1',
  author: _user('other'),
  type: MessageType.valueDefault,
  flags: 0,
  content: 'hello',
  timestamp: dateTimeFromUserSnowflakeOrNull(id)!,
  pinned: false,
  mentionEveryone: mentionEveryone,
  tts: false,
  mentions: mentions,
  mentionRoles: mentionRoles,
);

UserPartialResponse _user(String id) => UserPartialResponse(
  id: id,
  username: 'user-$id',
  discriminator: '0001',
  globalName: null,
  avatar: null,
  avatarColor: null,
  flags: 0,
);

Future<List<String>> _feedAfter(
  MentionFilters filters,
  MessageResponseSchema message,
) async {
  final FluxerDatabase db = openTestDatabase();
  await db.channelDao.upsertChannel(
    ChannelsCompanion.insert(
      id: 'channel-1',
      guildId: 'guild-1',
      name: 'general',
    ),
  );
  await db.memberDao.upsertMember(
    MembersCompanion.insert(
      userId: 'me',
      guildId: 'guild-1',
      roleIdsJson: const Value('["role-1"]'),
    ),
  );
  final GatewayEventHandler handler = GatewayEventHandler(
    database: db,
    currentUserId: 'me',
    resolveMentionFilters: () => filters,
  );
  await handler.handle(MessageCreateEvent(message: message));
  expect((await db.readStateDao.getReadState('channel-1'))?.mentionCount, 1);
  return <String>[
    for (final NotificationMentionFeedData row
        in await db.notificationDao.getMentionFeedOrdered())
      row.messageId,
  ];
}

void main() {
  final String id = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12));

  test('LFG game subscriptions never enable the player composer', () {
    // Mirror the announcement overwrites checked by the live role export.
    const read = PermissionBits.viewChannel | PermissionBits.readMessageHistory;
    const write =
        PermissionBits.sendMessages |
        PermissionBits.addReactions |
        ThreadPermissionBits.createPublicThreads |
        ThreadPermissionBits.createPrivateThreads |
        ThreadPermissionBits.sendMessagesInThreads;
    final overwrites = parseChannelPermissionOverwritesJson(
      '[{"id":"guild-1","type":0,"allow":"0","deny":"377957124160"},'
      '{"id":"publisher","type":1,"allow":"84992","deny":"0"}]',
    );
    for (final roles in [
      <String>{},
      {'game-1'},
      {'game-1', 'console'},
    ]) {
      final bits = applyChannelOverwriteStage(
        BigInt.parse('18577868258135617'),
        overwrites,
        guildId: 'guild-1',
        userId: 'me',
        memberRoleIds: roles,
        memberRecordPresent: true,
      ).toInt();
      expect(bits & read, read);
      expect(bits & write, 0);
      final permissions = channelMessagePermissionsFromBits(
        bits: bits,
        channelType: channels.ChannelType.guildAnnouncement,
      );
      expect(permissions.isComposerEnabled, isFalse);
      expect(permissions.canShowAttachControls, isFalse);
      expect(permissions.isVoiceEnabled, isFalse);
      expect(permissions.showsNoSendPermissionHint, isTrue);
    }
  });

  test(
    'LFG uses current game roles without reconnecting or counting a post twice',
    () async {
      final db = openTestDatabase();
      addTearDown(db.close);
      await db.guildDao.upsertServer(
        ServersCompanion.insert(
          id: 'guild-1',
          name: 'Community',
          memberCount: const Value(251),
          defaultMessageNotifications: const Value(0),
        ),
      );
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'lfg',
          type: const Value(5),
        ),
      );
      final mentions = <bool>[];
      final handler = GatewayEventHandler(
        database: db,
        currentUserId: 'me',
        messageMentionContextCache: MessageMentionContextCache(database: db),
        onMessageCreate: (d) {
          expect(d.snapshot.isDm, isFalse);
          expect(
            d.snapshot.notificationLevel,
            UserNotificationSettings.onlyMentions,
          );
          bool shouldAlert(bool dnd) => passesMessageNotificationRules(
            message: d.event.message,
            snapshot: d.snapshot,
            selfIsDnd: dnd,
          );
          expect(shouldAlert(true), isFalse);
          expect(shouldAlert(false), d.snapshot.mentionsCurrentUser);
          mentions.add(d.snapshot.mentionsCurrentUser);
        },
      );
      Future<void> roles(List<String> ids) => handler.handle(
        GuildMemberUpdateEvent(
          guildId: 'guild-1',
          member: GuildMemberResponse(
            user: _user('me'),
            roles: ids,
            joinedAt: DateTime.utc(2024),
            mute: false,
            deaf: false,
          ),
        ),
      );
      final expected = <String>[];
      var sequence = 0;
      Future<void> lobby(List<String> tags, {required bool alerted}) async {
        final post = _snowflakeForUtc(DateTime.utc(2026, 5, 6, 12, ++sequence));
        await handler.handle(
          MessageCreateEvent(
            message: _message(id: post, mentionRoles: tags),
          ),
        );
        if (alerted) {
          expected.insert(0, post);
        }
        expect(mentions, hasLength(sequence));
        expect(mentions.last, alerted);
        expect(
          (await db.readStateDao.getReadState('channel-1'))?.mentionCount ?? 0,
          expected.length,
        );
        expect(
          (await db.notificationDao.getMentionFeedOrdered()).map(
            (row) => row.messageId,
          ),
          expected,
        );
      }

      await roles(['console']);
      await lobby(['game-1'], alerted: false);
      await roles(['console', 'game-1']);
      await lobby(['game-1'], alerted: true);
      await lobby(['game-2'], alerted: false);
      for (final suppressed in [true, false]) {
        await handler.handle(
          UserGuildSettingsUpdateEvent(
            guildId: 'guild-1',
            data: <String, dynamic>{
              'guild_id': 'guild-1',
              'suppress_roles': suppressed,
              'version': suppressed ? 1 : 2,
            },
          ),
        );
        await lobby(['game-1'], alerted: !suppressed);
      }
      await lobby(['console', 'game-1'], alerted: true);
      await roles(['console']);
      await lobby(['game-1'], alerted: false);
      await lobby(['console'], alerted: true);
    },
  );

  test('role mention stays out of the feed when roles are filtered', () async {
    expect(
      await _feedAfter(
        const MentionFilters(includeRoles: false),
        _message(id: id, mentionRoles: const ['role-1']),
      ),
      isEmpty,
    );
  });

  test('everyone mention stays out when everyone is filtered', () async {
    expect(
      await _feedAfter(
        const MentionFilters(includeEveryone: false),
        _message(id: id, mentionEveryone: true),
      ),
      isEmpty,
    );
  });

  test('guild mention stays out when guilds are filtered', () async {
    expect(
      await _feedAfter(
        const MentionFilters(includeGuilds: false),
        _message(id: id, mentions: <UserPartialResponse>[_user('me')]),
      ),
      isEmpty,
    );
  });

  test('direct mention is kept when only roles are filtered', () async {
    expect(
      await _feedAfter(
        const MentionFilters(includeRoles: false),
        _message(id: id, mentions: <UserPartialResponse>[_user('me')]),
      ),
      <String>[id],
    );
  });
}
