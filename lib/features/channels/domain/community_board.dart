import 'package:fluxer_app/core/community_ids.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';

/// Picker values stay local. The wire format matches tool/fluxer-views/boards.ts.
enum CommunityBoard {
  calendar(
    -101,
    'Calendar',
    '[OpenPak: Calendar]',
    communityCalendarId,
    'Browse OpenPak events by date and game',
  ),
  games(
    -102,
    'Games',
    '[OpenPak: Games]',
    communityGamesId,
    'Browse OpenPak titles and live player counts',
  );

  const CommunityBoard(
    this.picker,
    this.label,
    this.marker,
    this.original,
    this.description,
  );
  final int picker;
  final String label;
  final String marker;
  final String original;
  final String description;

  static List<CommunityBoard> options(String? guildId) =>
      guildId == communityGuildId ? values : const [];

  static CommunityBoard? selection(String? guildId, int picker) {
    if (picker >= 0) {
      return null;
    }
    return options(guildId).firstWhere(
      (board) => board.picker == picker,
      orElse: () => throw ArgumentError.value(picker, 'picker'),
    );
  }

  static CommunityBoard? fromChannel(Channel channel) {
    if (channel.type != ChannelType.guildForum ||
        channel.guildId != communityGuildId) {
      return null;
    }
    final first = channel.topic?.split('\n').first.trim();
    return values.where((b) => b.marker == first).firstOrNull ??
        values.where((b) => b.original == channel.id).firstOrNull;
  }

  static String guidelines(Channel channel) {
    final topic = channel.topic ?? '';
    final board = fromChannel(channel);
    final lines = topic.split('\n');
    return board != null && lines.first.trim() == board.marker
        ? lines.skip(1).join('\n').trim()
        : topic.trim();
  }
}
