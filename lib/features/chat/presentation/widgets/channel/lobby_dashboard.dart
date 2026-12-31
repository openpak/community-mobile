import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:material_ui/material_ui.dart';

typedef SessionRoom = ({
  String title,
  bool restricted,
  int players,
  int capacity,
  List<String> friends,
});
typedef SessionData = ({
  int? online,
  int total,
  int responding,
  DateTime checked,
  List<SessionRoom> rooms,
});

SessionData parseSessions(Object? data) {
  if (data
      case {
        'online': final int? online,
        'responding': final int responding,
        'total': final int total,
        'checked': final String stamp,
        'rooms': final List<dynamic> rows,
      }
      when total > 0 &&
          responding >= 0 &&
          responding <= total &&
          (online ?? 0) >= 0) {
    final rooms = <SessionRoom>[];
    for (final row in rows) {
      if (row
          case {
            'title': final String title,
            'private': final bool restricted,
            'players': final int players,
            'capacity': final int capacity,
            'friends': final List<dynamic> friends,
          }
          when title.isNotEmpty &&
              players > 0 &&
              capacity >= players &&
              friends.length <= players &&
              friends.every((f) => f is String)) {
        rooms.add((
          title: title,
          restricted: restricted,
          players: players,
          capacity: capacity,
          friends: friends.cast<String>(),
        ));
      } else {
        throw const FormatException();
      }
    }
    return (
      online: online,
      responding: responding,
      total: total,
      checked: DateTime.parse(stamp).toLocal(),
      rooms: rooms,
    );
  }
  throw const FormatException();
}

class LobbyDashboard extends ConsumerStatefulWidget {
  const LobbyDashboard({required this.user, super.key});
  final String user;
  @override
  ConsumerState<LobbyDashboard> createState() => _LobbyState();
}

class _LobbyState extends ConsumerState<LobbyDashboard>
    with WidgetsBindingObserver {
  SessionData? data;
  bool failed = false;
  Timer? timer;
  CancelToken? request;
  bool active = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    active =
        (WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed) ==
        AppLifecycleState.resumed;
    if (active) {
      unawaited(load());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final resumed = state == AppLifecycleState.resumed;
    if (active == resumed) {
      return;
    }
    active = resumed;
    timer?.cancel();
    request?.cancel();
    setState(() {
      data = null;
      failed = false;
    });
    if (active) {
      unawaited(load());
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    request?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    if (!mounted || accountUserIdOrNull(ref) != widget.user) {
      return;
    }
    final cancel = request = CancelToken();
    SessionData? result;
    try {
      final reply = await ref
          .read(fluxerDioProvider)
          .post<Object?>(
            '/users/@me/openpak/lobbies',
            data: const <String, dynamic>{},
            cancelToken: cancel,
          );
      result = parseSessions(reply.data);
    } on Exception {
      result = null;
    }
    if (!mounted ||
        cancel.isCancelled ||
        accountUserIdOrNull(ref) != widget.user) {
      return;
    }
    setState(() {
      data = result;
      failed = result == null;
    });
    timer = Timer(const Duration(seconds: 15), load);
  }

  @override
  Widget build(BuildContext context) {
    return SessionBoard(data: data, failed: failed);
  }
}

class SessionBoard extends StatefulWidget {
  const SessionBoard({required this.data, this.failed = false, super.key});
  final SessionData? data;
  final bool failed;
  @override
  State<SessionBoard> createState() => _Board();
}

class _Board extends State<SessionBoard> {
  final search = TextEditingController();
  bool open = false;
  bool friends = false;
  bool publicOnly = false;
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    if (d == null) {
      return Center(
        child: widget.failed
            ? Text(FluxerLocalizations.of(context).openPakLobbyRetrying)
            : const CircularProgressIndicator(),
      );
    }
    final rooms = d.rooms
        .where(
          (r) =>
              (!open || r.players < r.capacity) &&
              (!friends || r.friends.isNotEmpty) &&
              (!publicOnly || !r.restricted) &&
              r.title.toLowerCase().contains(search.text.trim().toLowerCase()),
        )
        .toList();
    final theme = Theme.of(context);
    final metrics = [
      (
        Icons.people_outline,
        FluxerLocalizations.of(context).openPakLobbyConnected,
        d.online?.toString() ?? '—',
      ),
      (
        Icons.sports_esports,
        FluxerLocalizations.of(context).openPakLobbySessions,
        d.responding == 0 ? '—' : '${d.rooms.length}',
      ),
      (
        Icons.event_seat,
        FluxerLocalizations.of(context).openPakLobbySeats,
        d.responding == 0
            ? '—'
            : '${d.rooms.fold<int>(0, (n, r) => n + r.players)}',
      ),
      (
        Icons.wifi,
        FluxerLocalizations.of(context).openPakLobbyServers,
        '${d.responding}/${d.total}',
      ),
    ];
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 1 + (rooms.isEmpty ? 1 : rooms.length),
      itemBuilder: (context, i) {
        if (i == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                FluxerLocalizations.of(context).openPakLobbyTitle,
                style: theme.textTheme.headlineSmall,
              ),
              Text(
                FluxerLocalizations.of(context).openPakLobbyChecked(
                  TimeOfDay.fromDateTime(d.checked).format(context),
                ),
              ),
              LayoutBuilder(
                builder: (_, box) => Wrap(
                  children: [
                    for (final m in metrics)
                      SizedBox(
                        width: box.maxWidth / (box.maxWidth > 680 ? 4 : 2),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(m.$1, color: theme.colorScheme.primary),
                                Text(
                                  m.$3,
                                  style: theme.textTheme.headlineSmall,
                                ),
                                Text(m.$2),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (d.responding < d.total)
                Text(FluxerLocalizations.of(context).openPakLobbyPending),
              TextField(
                controller: search,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  labelText: FluxerLocalizations.of(context).openPakLobbySearch,
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: Text(
                      FluxerLocalizations.of(context).openPakLobbyAvailable,
                    ),
                    selected: open,
                    onSelected: (v) => setState(() => open = v),
                  ),
                  FilterChip(
                    label: Text(
                      FluxerLocalizations.of(context).openPakLobbyFriends,
                    ),
                    selected: friends,
                    onSelected: (v) => setState(() => friends = v),
                  ),
                  FilterChip(
                    label: Text(
                      FluxerLocalizations.of(context).openPakLobbyPublic,
                    ),
                    selected: publicOnly,
                    onSelected: (v) => setState(() => publicOnly = v),
                  ),
                  if (friends || open || publicOnly || search.text.isNotEmpty)
                    TextButton(
                      onPressed: () => setState(() {
                        search.clear();
                        open = friends = publicOnly = false;
                      }),
                      child: Text(
                        FluxerLocalizations.of(context).openPakLobbyClear,
                      ),
                    ),
                ],
              ),
            ],
          );
        }
        if (rooms.isEmpty) {
          return Center(
            child: Text(
              d.responding == 0
                  ? FluxerLocalizations.of(context).openPakLobbyUnavailable
                  : d.rooms.isEmpty
                  ? FluxerLocalizations.of(context).openPakLobbyNone
                  : FluxerLocalizations.of(context).openPakLobbyNoMatch,
            ),
          );
        }
        final r = rooms[i - 1];
        final available = r.capacity - r.players;
        final status = switch (available) {
          0 => FluxerLocalizations.of(context).openPakLobbyFull,
          1 => FluxerLocalizations.of(context).openPakLobbyOne,
          _ => FluxerLocalizations.of(
            context,
          ).openPakLobbyMany(available.toString()),
        };
        final info = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              r.restricted
                  ? FluxerLocalizations.of(context).openPakLobbyPrivateCount(
                      r.players.toString(),
                      r.capacity.toString(),
                    )
                  : FluxerLocalizations.of(context).openPakLobbyPublicCount(
                      r.players.toString(),
                      r.capacity.toString(),
                    ),
            ),
            Text(status, style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: r.players / r.capacity),
            if (r.friends.isNotEmpty)
              Text(
                FluxerLocalizations.of(
                  context,
                ).openPakLobbyPlaying(r.friends.length.toString()),
              ),
          ],
        );
        return Card(
          child: r.friends.isEmpty
              ? ListTile(title: Text(r.title), subtitle: info)
              : ExpansionTile(
                  key: ValueKey((
                    r.title,
                    r.restricted,
                    r.friends.join(','),
                    i,
                  )),
                  title: Text(r.title),
                  subtitle: info,
                  children: [
                    for (final name in r.friends)
                      ListTile(title: Text('@$name')),
                  ],
                ),
        );
      },
    );
  }
}
