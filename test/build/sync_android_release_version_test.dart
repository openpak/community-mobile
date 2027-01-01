import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final Directory root = _findProjectRoot(Directory.current);

  String read(String path) => File('${root.path}/$path').readAsStringSync();
  final String props = read('tool/release/android_release_version.properties');
  final String version = RegExp(
    r'^versionName=(\d+\.\d+\.\d+)$',
    multiLine: true,
  ).firstMatch(props)![1]!;
  final int base = int.parse(
    RegExp(r'^versionCode=(\d+)$', multiLine: true).firstMatch(props)![1]!,
  );
  final String recipe = read('tool/fdroid/org.openpak.community.yml');

  test('Community version and catalogue architecture codes agree', () {
    expect(
      read('pubspec.yaml').split('\n'),
      contains('version: $version+$base'),
    );
    const targets = ['android-arm', 'android-arm64', 'android-x64'];
    final builds = recipe.split('\n  - versionName: ').skip(1).toList();
    expect(builds, hasLength(targets.length));
    for (final (index, target) in targets.indexed) {
      final int code = base * 10 + index + 1;
      expect(
        builds[index],
        startsWith(
          '$version\n    versionCode: $code\n    commit: fdroid-community-v$version\n',
        ),
      );
      expect(builds[index], contains('$target --release/'));
      expect(recipe, contains("'%c * 10 + ${index + 1}'"));
    }
    expect(
      recipe,
      contains(
        'CurrentVersion: $version\nCurrentVersionCode: ${base * 10 + targets.length}\n',
      ),
    );
  });

  test('every catalogue locale has matching release notes for each ABI', () {
    const locales = [
      'de-DE',
      'en-US',
      'es-ES',
      'fr-FR',
      'it-IT',
      'ja-JP',
      'ko-KR',
      'nl-NL',
      'pl-PL',
      'pt-PT',
      'ru-RU',
    ];
    for (final locale in locales) {
      final path = 'fastlane/metadata/android/$locale/changelogs';
      final notes = read('$path/$base.txt').trim();
      expect(notes, isNotEmpty, reason: locale);
      expect(notes.runes.length, lessThanOrEqualTo(500), reason: locale);
      for (int i = 1; i <= 3; i++) {
        expect(
          read('$path/${base * 10 + i}.txt').trim(),
          notes,
          reason: locale,
        );
      }
    }
  });
}

Directory _findProjectRoot(Directory start) {
  Directory? current = start;
  while (current != null) {
    if (File('${current.path}/pubspec.yaml').existsSync()) {
      return current;
    }
    current = current.parent;
  }
  throw StateError('Could not find project root (pubspec.yaml)');
}
