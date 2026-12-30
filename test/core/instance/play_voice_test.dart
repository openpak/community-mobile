import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';

import '../../helpers/well_known_fixture.dart';

void main() {
  test('Play cannot enable calls before or after voice discovery', () {
    // Compare the runtime guard with the actual test build selection.
    // ignore: do_not_use_environment
    const provider = String.fromEnvironment('PUSH_PROVIDER');
    const play =
        provider == 'fcm' || provider == 'firebase' || appFlavor == 'stableFcm';
    final response = wellKnownFixture(
      media: 'https://community.openpak.org/media',
      staticCdn: 'https://community.openpak.org',
    );
    expect(response.features.voiceEnabled, isTrue);
    expect(AppBuildConfig.supportsLiveCalls, !play);
    expect(InstanceRuntimeConfig.defaults.voiceEnabled, !play);
    expect(InstanceRuntimeConfig.fromWellKnown(response).voiceEnabled, !play);
  });
}
