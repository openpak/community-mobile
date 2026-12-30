import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:material_ui/material_ui.dart';

const _labels = {'regular': 'Regular Battle', 'open': 'Anarchy (Open)'};

typedef _Room = ({
  String id,
  String host,
  String mode,
  int count,
  int capacity,
  bool hosting,
  List<String>? members,
});

typedef _Snapshot = ({List<_Room> rooms, List<String> modes});

_Snapshot _parse(Object? data, DateTime end) {
  if (data
      case {
        'end': final int until,
        'rooms': final List<dynamic> rows,
        'modes': final List<dynamic> modes,
      }
      when until == end.millisecondsSinceEpoch &&
          modes.every(_labels.containsKey)) {
    final rooms = <_Room>[];
    for (final row in rows) {
      if (row
          case {
            'id': final String id,
            'host': final String host,
            'mode': final String mode,
            'count': final int count,
            'capacity': final int capacity,
            'hosting': final bool hosting,
          }
          when modes.contains(mode) &&
              capacity >= 2 &&
              capacity <= 4 &&
              count > 0 &&
              count <= capacity) {
        final Object? roster = row['members'];
        if (roster == null
            ? hosting
            : roster is! List<dynamic> ||
                  roster.length != count ||
                  roster.first != host ||
                  roster.any((v) => v is! String)) {
          throw const FormatException();
        }
        rooms.add((
          id: id,
          host: host,
          mode: mode,
          count: count,
          capacity: capacity,
          hosting: hosting,
          members: roster is List<dynamic> ? roster.cast<String>() : null,
        ));
      } else {
        throw const FormatException();
      }
    }
    return (rooms: rooms, modes: modes.cast<String>());
  }
  throw const FormatException();
}

class RotationSquads extends ConsumerWidget {
  const RotationSquads({required this.slot, required this.end, super.key});
  final String slot;
  final DateTime end;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = accountUserIdOrNull(ref, watch: true);
    if (user == null || !end.isAfter(DateTime.now())) {
      return const SizedBox.shrink();
    }
    return _Panel(
      key: ValueKey((user, slot, end)),
      user: user,
      slot: slot,
      end: end,
    );
  }
}

class _Panel extends ConsumerStatefulWidget {
  const _Panel({
    required this.user,
    required this.slot,
    required this.end,
    required super.key,
  });
  final String user;
  final String slot;
  final DateTime end;

  @override
  ConsumerState<_Panel> createState() => _PanelState();
}

class _PanelState extends ConsumerState<_Panel> {
  late final Timer timer;
  final cancel = CancelToken();
  _Snapshot? snapshot;
  String? error;
  int capacity = 4;
  bool busy = false;
  bool expired = false;

  @override
  void initState() {
    super.initState();
    timer = Timer(widget.end.difference(DateTime.now()), () {
      cancel.cancel();
      setState(() => expired = true);
    });
  }

  @override
  void dispose() {
    timer.cancel();
    cancel.cancel();
    super.dispose();
  }

  Future<void> request(String action, {String? mode, String? room}) async {
    if (busy ||
        expired ||
        !widget.end.isAfter(DateTime.now()) ||
        accountUserIdOrNull(ref) != widget.user) {
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    _Snapshot? next;
    String? message;
    try {
      final reply = await ref
          .read(fluxerDioProvider)
          .post<Object?>(
            '/users/@me/openpak/squads',
            data: {
              'slot': widget.slot,
              'action': action,
              'room': ?room,
              if (mode != null) ...{'mode': mode, 'capacity': capacity},
            },
            cancelToken: cancel,
          );
      if (action != 'leave') {
        next = _parse(reply.data, widget.end);
      }
    } on DioException catch (e) {
      message = switch (e.response?.statusCode) {
        409 => 'That spot is no longer available. Check the squads again.',
        410 => 'Refresh the schedule to check this rotation.',
        429 => 'Please wait a moment before checking again.',
        _ => 'Couldn’t update squads. Please try again.',
      };
    } on FormatException {
      message = 'Refresh the schedule to check this rotation.';
    }
    if (!mounted || expired || accountUserIdOrNull(ref) != widget.user) {
      return;
    }
    setState(() {
      busy = false;
      snapshot = next;
      error = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (expired) {
      return const SizedBox.shrink();
    }
    final data = snapshot;
    final mine = data?.rooms.where((r) => r.members != null).firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton(
          onPressed: busy ? null : () => request('list'),
          child: Text(data == null ? 'Find a squad' : 'Refresh squads'),
        ),
        if (busy) const LinearProgressIndicator(),
        if (error case final text?)
          Semantics(liveRegion: true, child: Text(text)),
        if (data != null) ...[
          const Text(
            'Community members can see the host. Joining shares your name with the squad until you leave or the rotation ends. Start the game separately.',
          ),
          if (data.rooms.isEmpty) const Text('No squads yet.'),
          for (final r in data.rooms)
            if (mine == null || r == mine) ...[
              const Divider(),
              Text(
                '${_labels[r.mode]} · ${r.count}/${r.capacity}',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              Text('Host · ${r.host}'),
              if (r.members case final names?) ...[
                Text('Players · ${names.join(', ')}'),
                OutlinedButton(
                  onPressed: busy ? null : () => request('leave', room: r.id),
                  child: Text(r.hosting ? 'Close squad' : 'Leave squad'),
                ),
              ] else
                FilledButton(
                  onPressed: busy || r.count >= r.capacity
                      ? null
                      : () => request('join', room: r.id),
                  child: Text(
                    r.count >= r.capacity ? 'Squad full' : 'Join squad',
                  ),
                ),
            ],
          if (mine == null && data.modes.isNotEmpty) ...[
            const Divider(),
            const Text('Squad size'),
            Wrap(
              spacing: 8,
              children: [
                for (final n in [2, 3, 4])
                  ChoiceChip(
                    label: Text('$n'),
                    selected: capacity == n,
                    onSelected: busy
                        ? null
                        : (_) => setState(() => capacity = n),
                  ),
              ],
            ),
            for (final mode in data.modes)
              FilledButton(
                onPressed: busy ? null : () => request('create', mode: mode),
                child: Text('Host ${_labels[mode]}'),
              ),
          ],
        ],
      ],
    );
  }
}
