import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final tag in 'en de es fr it ja ko nl pl pt ru'.split(' ')) {
    test('OpenPak board text and variables in $tag', () {
      final strings = lookupFluxerLocalizations(Locale(tag));
      expect(
        strings.guildSettingsWebhooksInfo('CHANNEL_PATH'),
        contains('CHANNEL_PATH'),
      );
      expect(
        strings.systemPermissionMicrophoneMessage('APP_NAME'),
        contains('APP_NAME'),
      );
      expect(
        strings.systemPermissionCameraMessage('APP_NAME'),
        contains('APP_NAME'),
      );
      for (final n in [0, 1, 2, 5, 21, 22]) {
        expect(strings.openPakGameCount(n), contains(n.toString()));
      }
      expect(strings.openPakCodeCopied('Switch'), contains('Switch'));
      expect(strings.openPakShareReview('Kart'), contains('Kart'));
      if (tag == 'pl') expect(strings.openPakGameCount(22), '22 gry');
      if (tag == 'ru') expect(strings.openPakGameCount(21), '21 игра');
      if (tag != 'en') {
        expect(strings.openPakLiveNow, isNot('Live now'));
        expect(strings.openPakGameCount(2), isNot('2 games'));
      }
      expect(strings.openPakPlaying('17'), contains('17'));
      expect(strings.openPakDayEvents('DATE', 45), contains('DATE'));
      expect(strings.openPakDayEvents('DATE', 45), contains('45'));
      expect(strings.openPakFeatureCount('14', '19'), contains('14'));
      expect(strings.openPakFeatureCount('14', '19'), contains('19'));
      expect(strings.openPakCopyCode('Switch'), contains('Switch'));
      if (tag == 'en') {
        expect(strings.openPakLocalEvents(1), endsWith('1 event'));
        expect(strings.openPakLocalEvents(2), endsWith('2 events'));
      }
      if (tag != 'en') {
        expect(strings.openPakShowDiscussions, isNot('Show discussions'));
        expect(
          strings.openPakFindAGameOrConsole,
          isNot('Find a game or console'),
        );
      }
    });
  }
}
