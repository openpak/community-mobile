import 'package:flutter/widgets.dart' show SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';
import 'package:fluxer_app/core/desktop/tray/status_notifier_host_provider.dart';
import 'package:fluxer_app/core/desktop/tray/tray.dart';
import 'package:fluxer_app/core/desktop/tray/tray_actions.dart';
import 'package:fluxer_app/core/desktop/tray/tray_menu.dart';
import 'package:fluxer_app/core/desktop/tray/tray_state.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/profile/providers/user_status_service.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';

import '../../../helpers/fake_status_icon.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

DesktopTrayMenuState _menuState({
  required bool signedIn,
  bool unread = false,
}) => DesktopTrayMenuState(
  l10n: testL10n,
  productName: 'Fluxer',
  hasUnread: unread,
  userId: signedIn ? 'user-a' : null,
  presenceStatus: null,
  inVoice: true,
  selfMute: false,
  selfDeaf: false,
  updaterEnabled: false,
  updateAvailable: false,
);

class _SeededTrayMenuState extends Notifier<DesktopTrayMenuState> {
  @override
  DesktopTrayMenuState build() => _menuState(signedIn: false);

  void signOut() => state = _menuState(signedIn: false);
  void signIn({bool unread = false}) =>
      state = _menuState(signedIn: true, unread: unread);
}

final NotifierProvider<_SeededTrayMenuState, DesktopTrayMenuState>
_seededTrayMenuStateProvider =
    NotifierProvider<_SeededTrayMenuState, DesktopTrayMenuState>(
      _SeededTrayMenuState.new,
    );

class _RecordingActions extends DesktopTrayActions {
  _RecordingActions(super._container) : super(showWindow: () {}, quit: () {});
  final calls = <String>[];
  @override
  void openDms() => calls.add('dm');
  @override
  Future<void> openUpdates(String userId) async => calls.add('updates $userId');
  @override
  Future<void> markInboxRead(String userId) async => calls.add('read $userId');
  @override
  void setStatus(PresenceStatus status) => calls.add(status.json!);
}

void main() {
  testWidgets('queued shortcuts stay with the signed-in account', (
    tester,
  ) async {
    final container = ProviderContainer();
    final actions = _RecordingActions(container);
    final id = container.read(currentUserIdProvider.notifier);
    final auth = container.read(authStateProvider.notifier);
    id.set('user-a');
    auth.setAuthenticated(value: true);
    final menu = buildDesktopTrayMenu(
      state: _menuState(signedIn: true),
      visibilityLabel: 'Show',
      onToggleWindow: () {},
      actions: actions,
    ).whereType<StatusMenuAction>();
    void selectAll() {
      for (final label in [
        'Updates',
        testL10n.dmListDirectMessagesTitle,
        testL10n.keybindActionMarkAllInboxRead,
        testL10n.statusDnd,
      ]) {
        menu.singleWhere((a) => a.label == label).onSelected();
      }
    }

    const delay = Duration(milliseconds: 40);
    selectAll();
    await tester.pump(delay);
    expect(actions.calls, ['updates user-a', 'dm', 'read user-a', 'dnd']);
    actions.calls.clear();
    selectAll();
    id.set('user-b');
    await tester.pump(delay);
    expect(actions.calls, isEmpty);
    id.set('user-a');
    selectAll();
    auth.setAuthenticated(value: false);
    await tester.pump(delay);
    expect(actions.calls, isEmpty);
    selectAll();
    container.dispose();
    await tester.pump(delay);
    expect(actions.calls, isEmpty);
  });
  group('DesktopTray', () {
    testWidgets('sends the tray menu once the tray icon exists', (
      WidgetTester tester,
    ) async {
      final FakeStatusIcons icons = FakeStatusIcons();
      final ProviderContainer container = ProviderContainer(
        overrides: [
          desktopBehaviorPreferencesProvider.overrideWithBuild(
            (Ref ref, DesktopBehaviorPreferences notifier) =>
                const DesktopBehaviorPreferencesState(coloredTrayIcon: true),
          ),
          desktopTrayMenuStateProvider.overrideWith(
            (Ref ref) => ref.watch(_seededTrayMenuStateProvider),
          ),
          statusNotifierHostRegisteredProvider.overrideWith(
            (Ref ref) => Stream<bool>.value(true),
          ),
        ],
      );
      addTearDown(container.dispose);

      await DesktopTray.start(container, createIcon: icons.create);
      await tester.pumpWidget(const SizedBox.shrink());
      container
        ..read(_seededTrayMenuStateProvider.notifier).signIn()
        ..read(desktopTrayMenuStateProvider);
      await tester.pump();

      expect(icons.created, hasLength(1));
      final FakeStatusIcon icon = icons.last;
      expect(
        icon.calls.indexOf('setIcon'),
        lessThan(icon.calls.indexOf('setMenu')),
        reason: 'The menu is attached only after the icon has been set.',
      );
      expect(
        icon.menuLabels,
        contains(testL10n.desktopTrayOpenSettings),
        reason:
            'The menu must reflect the signed-in state that changed while '
            'the icon was being created.',
      );
      expect(icon.tooltip, 'Fluxer');
      container
        ..read(_seededTrayMenuStateProvider.notifier).signIn(unread: true)
        ..read(desktopTrayMenuStateProvider);
      await tester.pump();
      expect(
        icon.tooltip,
        'Fluxer • ${testL10n.desktopBadgeUnreadMessagesNoCount}',
      );

      final privateActions = [
        'Updates',
        testL10n.desktopTrayAccounts,
        testL10n.desktopTrayDisconnectVoice,
        testL10n.dmListDirectMessagesTitle,
        testL10n.statusDnd,
        testL10n.keybindActionMarkAllInboxRead,
      ];
      expect(icon.menuLabels, containsAll(privateActions));
      expect(icon.menuLabels.join(), isNot(contains('user-a')));
      container
        ..read(_seededTrayMenuStateProvider.notifier).signOut()
        ..read(desktopTrayMenuStateProvider);
      await tester.pump();
      expect(icon.menuLabels.where(privateActions.contains), isEmpty);
      expect(icon.tooltip, 'Fluxer');

      await releaseTestWidgetTree(tester);
    });
  });
}
