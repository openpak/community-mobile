import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/windows/app_identity.dart';

void main() {
  test('portable runner uses the Community notification identity', () {
    expect(windowsAppUserModelId(), 'org.openpak.community');
  }, skip: Platform.isWindows);

  test('each channel has its own notification activator guid', () {
    final Set<String> guids = AppBuildEnvironment.values
        .map(windowsNotificationActivatorGuidFor)
        .toSet();
    expect(guids, hasLength(AppBuildEnvironment.values.length));
    for (final String guid in guids) {
      expect(
        guid,
        matches(
          RegExp(
            r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
          ),
        ),
      );
    }
  });
}
