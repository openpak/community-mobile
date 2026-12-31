part of 'community_boards.dart';

class GameLibrary extends StatefulWidget {
  const GameLibrary({
    super.key,
    required this.games,
    required this.posts,
    required this.open,
    required this.busy,
    required this.refresh,
    this.error,
  });
  final List<GameCard> games;
  final Map<int, String> posts;
  final ValueChanged<String> open;
  final bool busy;
  final VoidCallback refresh;
  final String? error;
  @override
  State<GameLibrary> createState() => _LibraryState();
}

class _LibraryState extends State<GameLibrary> {
  String query = '';
  String? console;
  bool active = false;
  final scroll = ScrollController();
  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void change(VoidCallback update) {
    if (scroll.hasClients) {
      scroll.jumpTo(0);
    }
    setState(update);
  }

  @override
  Widget build(BuildContext context) {
    final consoles = widget.games.map((g) => g.console).toSet().toList()
      ..sort();
    final selected = consoles.contains(console) ? console : null;
    final visible = widget.games
        .where(
          (g) =>
              (selected == null || g.console == selected) &&
              (!active || (g.players ?? 0) > 0) &&
              '${g.name} ${g.console} ${g.status}'.toLowerCase().contains(
                query,
              ),
        )
        .toList();
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, box) {
        final compact = box.maxWidth < 550;
        final gap = compact ? 10.0 : 16.0;
        final width = box.maxWidth - gap * 2;
        final columns = (width / (compact ? 149 : 220)).floor().clamp(1, 6);
        final tile = (width - gap * (columns - 1)) / columns;
        final artHeight = tile.clamp(112.0, 310.0);
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        return CustomScrollView(
          controller: scroll,
          slivers: [
            SliverPadding(
              padding: EdgeInsets.all(gap),
              sliver: SliverList.list(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.search),
                            hintText: FluxerLocalizations.of(
                              context,
                            ).openPakFindAGameOrConsole,
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (s) =>
                              change(() => query = s.trim().toLowerCase()),
                        ),
                      ),
                      IconButton(
                        tooltip: FluxerLocalizations.of(context).openPakRefresh,
                        onPressed: widget.busy ? null : widget.refresh,
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterChip(
                          label: Text(
                            FluxerLocalizations.of(context).openPakPlayingNow,
                          ),
                          selected: active,
                          onSelected: (v) => change(() => active = v),
                        ),
                        for (final item in <String?>[null, ...consoles])
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: ChoiceChip(
                              showCheckmark: false,
                              label: Text(
                                item ??
                                    FluxerLocalizations.of(
                                      context,
                                    ).openPakAllConsoles,
                              ),
                              selected: selected == item,
                              onSelected: (_) => change(() => console = item),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    FluxerLocalizations.of(
                      context,
                    ).openPakGameCount(visible.length),
                    style: theme.textTheme.titleMedium,
                  ),
                  if (widget.busy) const LinearProgressIndicator(),
                  if (widget.error != null) Text(widget.error!),
                  if (!widget.busy && visible.isEmpty && widget.error == null)
                    Text(
                      FluxerLocalizations.of(context).openPakNoMatchingGames,
                    ),
                ],
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(gap, 0, gap, 24),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisSpacing: gap,
                  crossAxisSpacing: gap,
                  mainAxisExtent: artHeight + 28 + 80 * scale,
                ),
                itemCount: visible.length,
                itemBuilder: (context, index) {
                  final game = visible[index];
                  final thread = widget.posts[game.id];
                  return Material(
                    key: ValueKey(game.id),
                    color: theme.colorScheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(16),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => showDialog<void>(
                        context: context,
                        builder: (context) => _GameDetails(
                          game: game,
                          discuss: thread == null
                              ? null
                              : () {
                                  Navigator.pop(context);
                                  widget.open(thread);
                                },
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _Cover(game: game, height: artHeight),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          game.console,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.labelMedium,
                                        ),
                                      ),
                                      Text(
                                        game.status == 'Live'
                                            ? FluxerLocalizations.of(
                                                context,
                                              ).openPakStatusLive
                                            : FluxerLocalizations.of(
                                                context,
                                              ).openPakStatusBeta,
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(
                                              color: game.status == 'Live'
                                                  ? theme.colorScheme.primary
                                                  : theme.colorScheme.tertiary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    game.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      height: 1.2,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const Spacer(),
                                  _Playing(
                                    game: game,
                                    discussion: thread != null,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Playing extends StatelessWidget {
  const _Playing({required this.game, this.discussion = false});
  final GameCard game;
  final bool discussion;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final n = game.players ?? 0;
    return Row(
      children: [
        Icon(
          Icons.people_outline,
          size: 17,
          color: n > 0 ? colors.primary : colors.onSurfaceVariant,
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            FluxerLocalizations.of(context).openPakPlaying(n.toString()),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: colors.onSurfaceVariant),
          ),
        ),
        if (discussion)
          Icon(
            Icons.forum_outlined,
            semanticLabel: FluxerLocalizations.of(
              context,
            ).openPakDiscussionLabel,
            size: 16,
          ),
      ],
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({required this.game, required this.height});
  final GameCard game;
  final double height;
  @override
  Widget build(BuildContext context) {
    final hue = (game.id * 137.5) % 360;
    final url = game.art;
    final base = HSLColor.fromAHSL(1, hue, .49, .26).toColor();
    final accent = HSLColor.fromAHSL(1, (hue + 45) % 360, .59, .42).toColor();
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [base, accent],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -16,
            bottom: -22,
            child: Icon(
              Icons.sports_esports_outlined,
              size: height * 1.1,
              color: const Color(0x33FFFFFF),
            ),
          ),
          if (url == null)
            Center(
              child: Text(
                game.name.trim().isEmpty
                    ? '?'
                    : game.name.trim().characters.first.toUpperCase(),
                style: TextStyle(
                  fontSize: height * .45,
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
            )
          else
            Image.network(
              url,
              fit: BoxFit.contain,
              cacheWidth: 480,
              excludeFromSemantics: true,
              errorBuilder: (_, _, _) => const Center(
                child: Icon(
                  Icons.sports_esports_outlined,
                  size: 50,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Catalogue identity and edition must agree before showing a course link.
Uri? openMakerCourses(GameCard game, String query) {
  final edition = switch ((game.id, game.console)) {
    (10, 'Switch') => 'smm2',
    (1014, 'Wii U') => 'smm1',
    _ => null,
  };
  if (edition == null) {
    return null;
  }
  final search = query.trim();
  return Uri.https('maker.openpak.org', '/browse', {
    'game': edition,
    if (search.isNotEmpty) 'q': search,
  });
}

class _Courses extends StatefulWidget {
  const _Courses(this.game);
  final GameCard game;
  @override
  State<_Courses> createState() => _CoursesState();
}

class _CoursesState extends State<_Courses> {
  String query = '';
  Uri? fallback;
  Future<void> open(Uri url) async {
    try {
      if (await launchUrl(url, mode: LaunchMode.externalApplication)) {
        return;
      }
    } on Exception {
      // Keep the address selectable in this dialog without a browser.
    }
    if (mounted) {
      setState(() => fallback = url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final url = openMakerCourses(widget.game, query);
    if (url == null) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        TextField(
          maxLength: 100,
          decoration: InputDecoration(
            labelText: FluxerLocalizations.of(
              context,
            ).openPakCourseMakerTagOrID,
            counterText: '',
          ),
          textInputAction: TextInputAction.search,
          onChanged: (value) => setState(() {
            query = value;
            fallback = null;
          }),
          onSubmitted: (value) => open(openMakerCourses(widget.game, value)!),
        ),
        TextButton(
          onPressed: () => open(url),
          child: Text(
            query.trim().isEmpty
                ? FluxerLocalizations.of(context).openPakBrowseOpenMaker
                : FluxerLocalizations.of(context).openPakSearchOpenMaker,
          ),
        ),
        if (widget.game.console == 'Wii U')
          TextButton(
            onPressed: () => open(Uri.https('maker.openpak.org', '/history')),
            child: Text(
              FluxerLocalizations.of(context).openPakCourseHistoryBrowseOnly,
            ),
          ),
        if (fallback != null)
          SelectableText(
            FluxerLocalizations.of(
              context,
            ).openPakBrowserLink(fallback.toString()),
          ),
      ],
    );
  }
}

class _GameDetails extends StatelessWidget {
  const _GameDetails({required this.game, this.discuss});
  final GameCard game;
  final VoidCallback? discuss;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      clipBehavior: Clip.antiAlias,
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          children: [
            Stack(
              children: [
                _Cover(game: game, height: 208),
                const Positioned(
                  right: 8,
                  top: 8,
                  child: Material(shape: CircleBorder(), child: CloseButton()),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${game.console}  ·  ${game.status == 'Live' ? FluxerLocalizations.of(context).openPakStatusLive : FluxerLocalizations.of(context).openPakStatusBeta}',
                    style: theme.textTheme.labelLarge,
                  ),
                  Text(game.name, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  _Playing(game: game),
                  _Courses(game),
                  if (discuss != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: FilledButton.icon(
                        onPressed: discuss,
                        icon: const Icon(Icons.forum_outlined),
                        label: Text(
                          FluxerLocalizations.of(context).openPakOpenDiscussion,
                        ),
                      ),
                    ),
                  const SizedBox(height: 18),
                  Text(
                    game.total == 0
                        ? FluxerLocalizations.of(
                            context,
                          ).openPakNoFeatureListYet
                        : FluxerLocalizations.of(context).openPakFeatureCount(
                            game.features.length.toString(),
                            game.total.toString(),
                          ),
                    style: theme.textTheme.titleMedium,
                  ),
                  for (final feature in game.features)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(feature)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
