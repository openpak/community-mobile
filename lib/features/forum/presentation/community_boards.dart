import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart'
    show Clipboard, ClipboardData, MethodChannel;
import 'package:fluxer_app/features/forum/presentation/guide_titles.dart';
import 'package:fluxer_app/features/forum/presentation/rotation_squads.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

part 'community_calendar.dart';
part 'community_games.dart';

typedef EventCard = ({
  String id,
  String game,
  String title,
  String detail,
  DateTime start,
  DateTime end,
});

EventCard? parseEvent(dynamic row) {
  if (row case {
    'id': final String id,
    'game': final String game,
    'title': final String title,
    'start': final String from,
    'end': final String to,
  }) {
    final start = DateTime.tryParse(from)?.toLocal();
    final end = DateTime.tryParse(to)?.toLocal();
    if (start != null && end != null && end.isAfter(start)) {
      return (
        id: id,
        game: game,
        title: title,
        detail: row['detail'] is String ? row['detail'] as String : '',
        start: start,
        end: end,
      );
    }
  }
  return null;
}

Future<List<dynamic>> _fetchBoard(http.Client client, String path) async {
  final res = await client
      .get(Uri.https('openpak.org', '/api/v1/$path'))
      .timeout(const Duration(seconds: 20));
  if (res.statusCode != 200) {
    throw const FormatException();
  }
  if (jsonDecode(utf8.decode(res.bodyBytes)) case {
    'titles': final List<dynamic> rows,
  }) {
    return rows;
  }
  throw const FormatException();
}

class PakkaSchedule extends StatefulWidget {
  const PakkaSchedule({super.key});
  @override
  State<PakkaSchedule> createState() => _ScheduleState();
}

class _ScheduleState extends State<PakkaSchedule> {
  final client = http.Client();
  List<GameCard> games = const [];
  List<EventCard> events = [];
  Future<void> loadGames() async {
    try {
      final rows = await _fetchBoard(client, 'titles');
      if (mounted) {
        setState(() => games = gameCards(rows, null));
      }
    } on Exception {
      // The public schedule remains usable when covers are offline.
    }
  }

  bool loading = false;
  bool failed = false;
  Timer? expiry;
  late final Timer timer;
  @override
  void initState() {
    super.initState();
    unawaited(refresh());
    unawaited(loadGames());
    timer = Timer.periodic(
      const Duration(minutes: 5),
      (_) => unawaited(refresh()),
    );
  }

  @override
  void dispose() {
    expiry?.cancel();
    timer.cancel();
    client.close();
    super.dispose();
  }

  Future<void> refresh() async {
    if (loading) {
      return;
    }
    setState(() => loading = true);
    try {
      final uri = Uri.https(
        'openpak.org',
        '/static/announce/community/calendar.json',
        {'v': '${DateTime.now().millisecondsSinceEpoch ~/ 300000}'},
      );
      final res = await client.get(uri).timeout(const Duration(seconds: 15));
      if (res.statusCode != 200) {
        throw const FormatException();
      }
      if (jsonDecode(utf8.decode(res.bodyBytes)) case {
        'checked': final String checked,
        'events': final List<dynamic> rows,
      }) {
        final age = DateTime.now().difference(DateTime.parse(checked));
        if (age >= const Duration(minutes: 15) ||
            age < const Duration(minutes: -1)) {
          throw const FormatException();
        }
        if (!mounted) {
          return;
        }
        expiry?.cancel();
        expiry = Timer(const Duration(minutes: 15) - age, () {
          if (mounted) {
            setState(() => failed = true);
          }
        });
        events = rows.map(parseEvent).whereType<EventCard>().toList();
        failed = false;
      } else {
        throw const FormatException();
      }
    } on Exception {
      failed = true;
    }
    if (mounted) {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (failed)
        TextButton(
          onPressed: refresh,
          child: Text(
            FluxerLocalizations.of(
              context,
            ).openPakScheduleUnavailableOrOutOfDate,
          ),
        ),
      Expanded(
        child: CommunityCalendar(
          events: events,
          loading: loading,
          games: games,
          stale: failed,
        ),
      ),
    ],
  );
}

bool occursOn(EventCard event, DateTime day) =>
    event.start.isBefore(DateTime(day.year, day.month, day.day + 1)) &&
    event.end.isAfter(DateTime(day.year, day.month, day.day));

class CommunityCalendar extends StatefulWidget {
  const CommunityCalendar({
    super.key,
    required this.events,
    required this.loading,
    this.games = const [],
    this.stale = false,
  });
  final List<EventCard> events;
  final List<GameCard> games;
  final bool stale;

  final bool loading;
  @override
  State<CommunityCalendar> createState() => _CalendarState();
}

typedef GameCard = ({
  int id,
  String name,
  String console,
  String status,
  int? players,
  String? art,
  List<String> features,
  int total,
});

List<GameCard> gameCards(List<dynamic> titles, List<dynamic>? presence) {
  final counts = <(String, String), int>{};
  for (final row in presence ?? const []) {
    if (row case {
      'namespace': final String ns,
      'title_id': final String id,
      'players': final int n,
    } when n >= 0) {
      counts[(ns.toLowerCase(), id.toLowerCase())] = n;
    }
  }
  final result = <GameCard>[];
  for (final row in titles) {
    if (row case {
      'id': final int id,
      'console': final String console,
      'name': final String name,
      'status': final String phase,
    }) {
      if (phase != 'live' && phase != 'beta') {
        continue;
      }
      final ns = console.toLowerCase().replaceAll(' ', '');
      final ids = <String>{
        if (row['title_id'] case final String primary) primary.toLowerCase(),
        if (row['title_ids'] case final List<dynamic> aliases)
          for (final alias in aliases.whereType<String>()) alias.toLowerCase(),
      }..remove('');
      final values = ids.map((key) => counts[(ns, key)]).whereType<int>();
      final features = row['features'] is List<dynamic>
          ? row['features'] as List<dynamic>
          : const <dynamic>[];
      final art = row['art_url'];
      final hasArt =
          art is String &&
          RegExp(
            r'^/(?:static/art/titles/[a-zA-Z0-9._-]+|titles/icon/[a-fA-F0-9]+)(?:\?v=[a-zA-Z0-9]+)?$',
          ).hasMatch(art);
      result.add((
        art: hasArt ? 'https://openpak.org$art' : null,
        features: [
          for (final feature in features)
            if (feature case {'supported': true, 'label': final String label})
              label,
        ],
        total: features.length,
        id: id,
        console: console,
        name: name,
        status: phase == 'live' ? 'Live' : 'Beta',
        players: values.isEmpty ? null : values.reduce((a, b) => a + b),
      ));
    }
  }
  result.sort((a, b) {
    final diff = (b.players ?? -1).compareTo(a.players ?? -1);
    return diff == 0 ? a.name.compareTo(b.name) : diff;
  });
  return result;
}

class CommunityGames extends StatefulWidget {
  const CommunityGames({super.key, required this.open, required this.posts});
  final ValueChanged<String> open;
  final Map<int, String> posts;
  @override
  State<CommunityGames> createState() => _GamesState();
}

class _GamesState extends State<CommunityGames> {
  final client = http.Client();
  List<dynamic>? titles;
  List<GameCard> games = [];
  bool busy = false;
  bool failed = false;

  late final Timer timer;
  @override
  void initState() {
    super.initState();
    unawaited(refresh());
    timer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => unawaited(refresh()),
    );
  }

  @override
  void dispose() {
    timer.cancel();
    client.close();
    super.dispose();
  }

  Future<void> refresh() async {
    if (busy) {
      return;
    }
    setState(() => busy = true);
    List<dynamic>? counts;
    try {
      titles ??= await _fetchBoard(client, 'titles');
      if (!mounted) {
        return;
      }
      counts = await _fetchBoard(client, 'status');
    } on Exception {
      counts = null;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      failed = counts == null;
      games = gameCards(titles ?? [], counts);
      busy = false;
    });
  }

  @override
  Widget build(BuildContext context) => GameLibrary(
    games: games,
    posts: widget.posts,
    open: widget.open,
    busy: busy,
    error: !failed
        ? null
        : titles == null
        ? FluxerLocalizations.of(context).openPakCouldNotLoadGamesTryRefresh
        : FluxerLocalizations.of(context).openPakPlayerCountsUnavailable,
    refresh: () {
      titles = null;
      unawaited(refresh());
    },
  );
}

const guideLanguages = {
  'en': 'English',
  'es': 'Español',
  'pt': 'Português',
  'fr': 'Français',
  'de': 'Deutsch',
  'it': 'Italiano',
  'ja': '日本語',
  'ko': '한국어',
  'pl': 'Polski',
  'nl': 'Nederlands',
};
Uri videoUrl(String slug, String lang) =>
    Uri.https('openpak.org', '/media/guides/videos/$lang/$slug.mp4');

class GuideVideos extends StatefulWidget {
  const GuideVideos({super.key});
  @override
  State<GuideVideos> createState() => _GuideVideosState();
}

class _GuideVideosState extends State<GuideVideos> {
  String? choice;
  final search = TextEditingController();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  Future<void> play(Uri uri) async {
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        return;
      }
    } on Exception {
      /* Show the fallback below. */
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            FluxerLocalizations.of(context).openPakCouldNotOpenVideoCheckYour,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final lang = choice ?? (guideLanguages.containsKey(locale) ? locale : 'en');
    final query = search.text.trim().toLowerCase();
    final matches = guideTitles.entries.where(
      (guide) => guide.value[lang]!.toLowerCase().contains(query),
    );
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Text(
          FluxerLocalizations.of(context).openPakHelpVideosPakka,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        DropdownButton<String>(
          isExpanded: true,
          value: lang,
          onChanged: (value) {
            if (value == null || value == lang) {
              return;
            }
            setState(() {
              choice = value;
              search.clear();
            });
          },
          items: [
            for (final entry in guideLanguages.entries)
              DropdownMenuItem(value: entry.key, child: Text(entry.value)),
          ],
        ),
        TextField(
          controller: search,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            labelText: FluxerLocalizations.of(context).openPakSearchGuides,
            prefixIcon: const Icon(Icons.search),
            border: const OutlineInputBorder(),
            suffixIcon: search.text.isEmpty
                ? null
                : IconButton(
                    tooltip: FluxerLocalizations.of(context).openPakClearSearch,
                    icon: const Icon(Icons.clear),
                    onPressed: () => setState(search.clear),
                  ),
          ),
          onChanged: (_) => setState(() {}),
        ),
        if (matches.isEmpty)
          Semantics(
            liveRegion: true,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                FluxerLocalizations.of(context).openPakNoMatchingGuides,
              ),
            ),
          ),
        for (final guide in matches)
          ListTile(
            leading: const Icon(Icons.play_circle_outline),
            title: Text(guide.value[lang]!),
            onTap: () => unawaited(play(videoUrl(guide.key, lang))),
          ),
      ],
    );
  }
}
