part of 'community_boards.dart';

Color _eventColor(EventCard e) {
  const palette = [
    Color(0xff29baa7),
    Color(0xff9482ee),
    Color(0xfff89e48),
    Color(0xffe97395),
    Color(0xff459de9),
    Color(0xff8abd50),
  ];
  final key = e.game;
  return palette[key.codeUnits.fold<int>(0, (sum, c) => sum + c) %
      palette.length];
}

// Reserve the same space on empty days so date numbers stay aligned.
Widget _eventDot(
  DateTime date,
  bool hasEvents,
  bool selected,
  ColorScheme colors,
) {
  final accent = colors.brightness == Brightness.dark
      ? const Color(0xff55d6c6)
      : const Color(0xff00796b);
  return SizedBox.square(
    dimension: 6,
    child: hasEvents
        ? DecoratedBox(
            key: ValueKey('event-dot-${date.day}'),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? colors.onPrimary : accent,
            ),
          )
        : null,
  );
}

class _CalendarState extends State<CommunityCalendar> {
  DateTime day = DateUtils.dateOnly(DateTime.now());
  String? game;
  bool daily = false;
  String? selectedEvent;
  void select(DateTime d, {bool agenda = true}) => setState(() {
    day = d;
    daily = agenda;
    selectedEvent = null;
  });
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final now = DateTime.now();
    final start = DateTime(day.year, day.month);
    final days = DateTime(day.year, day.month + 1, 0).day;
    final offset = start.weekday - 1;
    final games = widget.events.map((e) => e.game).toSet().toList()..sort();
    final filter = game;
    if (filter != null && !games.contains(filter)) {
      games.add(filter);
    }
    final events =
        widget.events.where((e) => filter == null || e.game == filter).toList()
          ..sort((a, b) => a.start.compareTo(b.start));
    final agenda = events.where((e) => occursOn(e, day)).toList();
    final activeEvent = agenda.where((e) => e.id == selectedEvent).firstOrNull;
    void back() {
      if (activeEvent != null) {
        setState(() => selectedEvent = null);
      } else {
        select(day, agenda: false);
      }
    }

    final next = events
        .where((e) => e.start.isAfter(day) && !occursOn(e, day))
        .firstOrNull;
    final header = Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: FluxerLocalizations.of(context).openPakPreviousMonth,
              onPressed: () =>
                  select(DateTime(day.year, day.month - 1), agenda: false),
              icon: const Icon(Icons.chevron_left),
            ),
            Flexible(
              child: Text(
                DateFormat.yMMMM(
                  Localizations.localeOf(context).toString(),
                ).format(day),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            IconButton(
              tooltip: FluxerLocalizations.of(context).openPakNextMonth,
              onPressed: () =>
                  select(DateTime(day.year, day.month + 1), agenda: false),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        OutlinedButton(
          onPressed: () => select(DateUtils.dateOnly(now)),
          child: Text(FluxerLocalizations.of(context).openPakToday),
        ),
        TextButton.icon(
          onPressed: () => showDialog<void>(
            context: context,
            builder: (_) => _ScheduleSubscription(filter),
          ),
          icon: const Icon(Icons.calendar_today),
          label: Text(FluxerLocalizations.of(context).openPakSubscribe),
        ),
        TextButton.icon(
          onPressed: () async {
            final url = Uri.https('kart.openpak.org', '/cups');
            try {
              if (await launchUrl(url, mode: LaunchMode.externalApplication)) {
                return;
              }
            } on Exception {
              // Provide the address even if there is no browser installed.
            }
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: SelectableText(
                    FluxerLocalizations.of(
                      context,
                    ).openPakCupResultsUrl(url.toString()),
                  ),
                ),
              );
            }
          },
          icon: const Icon(Icons.emoji_events_outlined),
          label: Text(FluxerLocalizations.of(context).openPakCupResults),
        ),
        if (games.isNotEmpty)
          DropdownButton<String>(
            isExpanded: true,
            value: filter ?? '',
            items: [
              DropdownMenuItem(
                value: '',
                child: Text(FluxerLocalizations.of(context).openPakAllGames),
              ),
              for (final name in games)
                DropdownMenuItem(
                  value: name,
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (s) => setState(() {
              game = s == '' ? null : s;
              selectedEvent = null;
            }),
          ),
      ],
    );
    final month = LayoutBuilder(
      builder: (context, box) {
        final large = box.maxWidth >= 560;
        return Table(
          children: [
            TableRow(
              children: [
                for (final label in [
                  for (var index = 0; index < 7; index++)
                    DateFormat.E(
                      Localizations.localeOf(context).toString(),
                    ).format(DateTime(2024, 1, index + 1)),
                ])
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Center(
                      child: Text(label, style: theme.textTheme.labelSmall),
                    ),
                  ),
              ],
            ),
            for (int week = 0; week < offset + days; week += 7)
              TableRow(
                children: [
                  for (int index = week; index < week + 7; index++)
                    if (index < offset || index >= offset + days)
                      const SizedBox.shrink()
                    else
                      Builder(
                        builder: (context) {
                          final d = DateTime(
                            day.year,
                            day.month,
                            index - offset + 1,
                          );
                          final hits = events
                              .where((e) => occursOn(e, d))
                              .toList();
                          final selected = day == d;
                          final today = DateUtils.isSameDay(now, d);
                          final ink = selected
                              ? colors.onPrimary
                              : colors.onSurface;

                          return Semantics(
                            selected: selected,
                            label: FluxerLocalizations.of(context)
                                .openPakDayEvents(
                                  DateFormat.yMMMMd(
                                    Localizations.localeOf(context).toString(),
                                  ).format(d),
                                  hits.length,
                                ),
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: Material(
                                color: selected
                                    ? colors.primary
                                    : hits.isEmpty
                                    ? colors.surfaceContainerLow
                                    : colors.surfaceContainerHigh,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  side: today
                                      ? BorderSide(
                                          color: colors.primary,
                                          width: 2,
                                        )
                                      : BorderSide.none,
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  onTap: () => select(d),
                                  child: ExcludeSemantics(
                                    child: Container(
                                      constraints: BoxConstraints(
                                        minHeight: large ? 76 : 46,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 6,
                                        horizontal: 2,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            '${d.day}',
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: ink,
                                              fontWeight: today || selected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          if (!large)
                                            _eventDot(
                                              d,
                                              hits.isNotEmpty,
                                              selected,
                                              colors,
                                            )
                                          else ...[
                                            for (final event in hits.take(2))
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  bottom: 2,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    if (calendarGame(
                                                          event.game,
                                                          widget.games,
                                                        )?.art
                                                        case final String art)
                                                      Image.network(
                                                        art,
                                                        width: 18,
                                                        height: 18,
                                                        cacheWidth: 48,
                                                        fit: BoxFit.cover,
                                                        errorBuilder:
                                                            (_, _, _) => Icon(
                                                              Icons
                                                                  .sports_esports,
                                                              size: 18,
                                                              color: ink,
                                                            ),
                                                      )
                                                    else
                                                      Icon(
                                                        Icons.sports_esports,
                                                        size: 18,
                                                        color: selected
                                                            ? ink
                                                            : _eventColor(
                                                                event,
                                                              ),
                                                      ),
                                                    Expanded(
                                                      child: Text(
                                                        event.title,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                          fontSize: 11,
                                                          color: ink,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            if (hits.length > 2)
                                              Text(
                                                '+${hits.length - 2}',
                                                style: TextStyle(
                                                  color: ink,
                                                  fontSize: 10,
                                                ),
                                              ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                ],
              ),
          ],
        );
      },
    );
    final details = <Widget>[
      Text(
        DateFormat.MMMMEEEEd(
          Localizations.localeOf(context).toString(),
        ).format(day),
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      Text(
        FluxerLocalizations.of(context).openPakLocalEvents(agenda.length),
        style: theme.textTheme.labelMedium,
      ),
      const SizedBox(height: 12),
      if (agenda.isEmpty && !widget.loading) ...[
        Text(FluxerLocalizations.of(context).openPakNoEventsOnThisDay),
        if (next != null)
          TextButton(
            onPressed: () => select(DateUtils.dateOnly(next.start)),
            child: Text(
              '${FluxerLocalizations.of(context).openPakNextEvent} · ${DateFormat.MMMd(Localizations.localeOf(context).toString()).format(next.start)}',
            ),
          ),
      ],
      for (final e in activeEvent == null ? agenda : [activeEvent])
        _AgendaItem(
          expanded: activeEvent != null,
          onToggle: () =>
              setState(() => selectedEvent = activeEvent == null ? e.id : null),
          key: ValueKey((e.id, day)),
          event: e,
          now: now,
          game: calendarGame(e.game, widget.games),
          stale: widget.stale || widget.loading,
        ),
    ];
    return PopScope<Object?>(
      canPop: !daily,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && daily) {
          back();
        }
      },
      child: ListView(
        key: ValueKey((daily, day, filter, activeEvent?.id)),
        padding: const EdgeInsets.all(12),
        children: [
          header,
          if (widget.loading) const LinearProgressIndicator(),
          if (!daily)
            month
          else ...[
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: back,
                icon: const Icon(Icons.arrow_back),
                label: Text(
                  activeEvent == null
                      ? FluxerLocalizations.of(context).openPakBackToMonth
                      : FluxerLocalizations.of(context).openPakBackToDay,
                ),
              ),
            ),
            ...details,
          ],
        ],
      ),
    );
  }
}

GameCard? calendarGame(String label, List<GameCard> games) {
  final parts = label.split(' · ');
  final matches = games.where(
    (g) =>
        g.name == parts.first &&
        (parts.length == 1 || (parts.length == 2 && g.console == parts.last)),
  );
  return matches.length == 1 ? matches.first : null;
}

// Pakka namespaces cups by edition. The same number can exist on both consoles.
typedef CalendarDestination = ({
  Uri url,
  Uri? composer,
  String label,
  String? code,
  String? console,
});

// Only public references go to the composer. Never forward a description or code.
Uri? _composer(String kind, String number) {
  final community = switch (kind) {
    'mk8' => '15978639002408142580',
    'mk8d' => '11174369897908572408',
    's3' => '16400792646994346638',
    _ => null,
  };
  if (community == null ||
      !RegExp(r'^[1-9][0-9]{0,9}$').hasMatch(number) ||
      int.parse(number) > 0xffffffff) {
    return null;
  }
  return Uri.https('verse.openpak.org', '/new', {
    'community': community,
    'event': '$kind-$number',
  });
}

CalendarDestination? calendarDestination(EventCard event) {
  if (event.game == 'Splatoon 3' &&
      event.id == 's3/${event.start.millisecondsSinceEpoch ~/ 1000}') {
    return (
      url: Uri.https('splat.openpak.org', '/splatoon3'),
      composer: _composer('s3', event.id.substring(3)),
      label: 'View OpenSplat schedule',
      code: null,
      console: null,
    );
  }
  final edition = switch (event.game) {
    'Mario Kart 8 · Wii U' => ('Wii U', ''),
    'Mario Kart 8 Deluxe · Switch' => ('Switch', '/mk8d'),
    _ => null,
  };
  if (edition == null || !event.id.startsWith('${event.game}/')) {
    return null;
  }
  final number = event.id.substring(event.game.length + 1);
  if (!RegExp(r'^[1-9][0-9]{0,9}$').hasMatch(number) ||
      int.parse(number) > 0xffffffff) {
    return null;
  }
  final code = RegExp(
    r'^Tournament code ([0-9]{12})(?:\n|$)',
  ).firstMatch(event.detail)?.group(1);
  return (
    url: Uri.https('kart.openpak.org', '${edition.$2}/tournaments/$number'),
    composer: _composer(edition.$1 == 'Switch' ? 'mk8d' : 'mk8', number),
    label: 'View ${edition.$1} cup on OpenKart',
    code: code,
    console: edition.$1,
  );
}

class _AgendaItem extends StatefulWidget {
  const _AgendaItem({
    super.key,
    required this.event,
    required this.expanded,
    required this.onToggle,
    required this.now,
    required this.game,
    required this.stale,
  });
  final bool expanded;
  final VoidCallback onToggle;
  final GameCard? game;
  final bool stale;
  final EventCard event;
  final DateTime now;
  @override
  State<_AgendaItem> createState() => _AgendaItemState();
}

class _AgendaItemState extends State<_AgendaItem> {
  Future<void> useDestination(
    CalendarDestination target, {
    bool copy = false,
    bool share = false,
  }) async {
    if (widget.stale ||
        !widget.event.end.isAfter(DateTime.now()) ||
        calendarDestination(widget.event) != target) {
      return;
    }
    var message = FluxerLocalizations.of(
      context,
    ).openPakCouldNotOpenTheEventPage;
    try {
      if (copy) {
        message = FluxerLocalizations.of(
          context,
        ).openPakCodeCopied(target.console!);
        await Clipboard.setData(ClipboardData(text: target.code!));
      } else if (await launchUrl(
        share ? target.composer! : target.url,
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } on Exception {
      if (copy) {
        message = FluxerLocalizations.of(context).openPakCouldNotCopyTheCode;
      }
    }
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> reviewDraft(CalendarDestination target) async {
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(FluxerLocalizations.of(context).openPakShareToOpenVerse),
        content: SingleChildScrollView(
          child: Text(
            FluxerLocalizations.of(
              context,
            ).openPakShareReview(widget.event.game),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(FluxerLocalizations.of(context).openPakCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(FluxerLocalizations.of(context).openPakOpenComposer),
          ),
        ],
      ),
    );
    if (mounted && (approved ?? false)) {
      await useDestination(target, share: true);
    }
  }

  bool opening = false;
  Future<void> addEvent() async {
    final e = widget.event;
    if (opening || widget.stale || !e.end.isAfter(DateTime.now())) {
      return;
    }
    setState(() => opening = true);
    var opened = false;
    try {
      opened =
          await const MethodChannel(
            'org.openpak.community/calendar',
          ).invokeMethod<bool>('draft', {
            'title': e.title,
            'game': e.game,
            'start': e.start.millisecondsSinceEpoch,
            'end': e.end.millisecondsSinceEpoch,
          }) ??
          false;
    } on Exception {
      opened = false;
    }
    if (!mounted) {
      return;
    }
    setState(() => opening = false);
    if (!opened) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            FluxerLocalizations.of(context).openPakCouldNotOpenACalendarApp,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.event;
    final now = widget.now;
    final destination = calendarDestination(e);
    final theme = Theme.of(context);
    final active = !now.isBefore(e.start) && now.isBefore(e.end);
    final locale = Localizations.localeOf(context).toString();
    final formatter = DateUtils.isSameDay(e.start, e.end)
        ? DateFormat.Hm(locale)
        : DateFormat.MMMd(locale).add_Hm();
    final times = '${formatter.format(e.start)} – ${formatter.format(e.end)}';

    final expanded = widget.expanded;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(14),
        border: Border(left: BorderSide(width: 4, color: _eventColor(e))),
      ),
      child: Material(
        color: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: widget.onToggle,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      active
                          ? '${FluxerLocalizations.of(context).openPakLiveNow}  ·  $times'
                          : times,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      e.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (e.game.isNotEmpty)
                      Text(e.game, style: theme.textTheme.bodyMedium),
                    if (expanded && e.detail.isNotEmpty) ...[
                      const Divider(height: 22),
                      Text(
                        e.detail,
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.55,
                        ),
                      ),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            expanded
                                ? FluxerLocalizations.of(
                                    context,
                                  ).openPakHideDetails
                                : FluxerLocalizations.of(
                                    context,
                                  ).openPakEventDetails,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                        Icon(expanded ? Icons.expand_less : Icons.expand_more),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (expanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (widget.game case final game?) ...[
                      Semantics(
                        image: true,
                        label: game.name,
                        child: ExcludeSemantics(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: _Cover(game: game, height: 146),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(game.console, style: theme.textTheme.labelLarge),
                    ],
                    Text(
                      '${FluxerLocalizations.of(context).openPakStarts} · ${DateFormat.yMMMd(Localizations.localeOf(context).toString()).add_Hm().format(e.start)}',
                    ),
                    Text(
                      '${FluxerLocalizations.of(context).openPakEnds} · ${DateFormat.yMMMd(Localizations.localeOf(context).toString()).add_Hm().format(e.end)}',
                    ),
                    if (destination != null &&
                        !widget.stale &&
                        now.isBefore(e.end)) ...[
                      TextButton(
                        onPressed: () => useDestination(destination),
                        child: Text(
                          destination.console == null
                              ? FluxerLocalizations.of(
                                  context,
                                ).openPakViewSchedule
                              : FluxerLocalizations.of(
                                  context,
                                ).openPakViewCup(destination.console!),
                        ),
                      ),
                      if (e.game == 'Splatoon 3' &&
                          e.title ==
                              FluxerLocalizations.of(
                                context,
                              ).openPakStageRotation)
                        RotationSquads(slot: e.id, end: e.end),
                      if (destination.composer != null)
                        TextButton(
                          onPressed: () => reviewDraft(destination),
                          child: Text(
                            FluxerLocalizations.of(
                              context,
                            ).openPakShareToOpenVerse,
                          ),
                        ),
                      if (destination.code != null)
                        OutlinedButton.icon(
                          onPressed: () =>
                              useDestination(destination, copy: true),
                          icon: const Icon(Icons.copy),
                          label: Text(
                            FluxerLocalizations.of(
                              context,
                            ).openPakCopyCode(destination.console ?? ''),
                          ),
                        ),
                    ],
                    if (!now.isBefore(e.end))
                      Text(FluxerLocalizations.of(context).openPakEventEnded)
                    else if (!kIsWeb &&
                        defaultTargetPlatform == TargetPlatform.android) ...[
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: widget.stale || opening ? null : addEvent,
                        icon: const Icon(Icons.event_available),
                        label: Text(
                          FluxerLocalizations.of(context).openPakAddToCalendar,
                        ),
                      ),
                      Text(
                        FluxerLocalizations.of(
                          context,
                        ).openPakChooseAReminderBeforeSavingSaved,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ScheduleSubscription extends StatefulWidget {
  const _ScheduleSubscription(this.game);
  final String? game;
  @override
  State<_ScheduleSubscription> createState() => _ScheduleSubscriptionState();
}

class _ScheduleSubscriptionState extends State<_ScheduleSubscription> {
  bool remind = false;
  String feedback = '';
  String get link {
    final parameters = {
      if (widget.game != null) 'game': widget.game!,
      if (remind) 'reminder': '15',
    };
    return Uri.https(
      'openpak.org',
      '/calendar.ics',
      parameters.isEmpty ? null : parameters,
    ).toString();
  }

  Future<void> copy() async {
    final url = link;
    String message;
    try {
      await Clipboard.setData(ClipboardData(text: url));
      message = FluxerLocalizations.of(context).openPakLinkCopied;
    } on Exception {
      message = FluxerLocalizations.of(context).openPakSelectTheLinkAndCopyIt;
    }
    if (mounted && url == link) {
      setState(() => feedback = message);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: Text(
      FluxerLocalizations.of(context).openPakSubscribeTo(
        widget.game ?? FluxerLocalizations.of(context).openPakAllGames,
      ),
    ),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          FluxerLocalizations.of(context).openPakPasteThisLinkIntoSubscribeBy,
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(FluxerLocalizations.of(context).openPakReminders),
          value: remind,
          onChanged: (value) => setState(() {
            remind = value ?? false;
            feedback = '';
          }),
        ),
        SelectableText(link, key: ValueKey(link)),
        if (feedback.isNotEmpty)
          Semantics(liveRegion: true, child: Text(feedback)),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(FluxerLocalizations.of(context).openPakClose),
      ),
      FilledButton(
        onPressed: copy,
        child: Text(FluxerLocalizations.of(context).openPakCopyLink),
      ),
    ],
  );
}
