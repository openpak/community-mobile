// Android catalogue builds use only the libraries compiled by livekit-source.sh.
import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';

Future<void> main(List<String> args) async {
  await build(args, (input, output) async {
    if (!input.config.buildCodeAssets) return;
    final code = input.config.code;
    if (code.targetOS != OS.android) {
      throw UnsupportedError('Expected an Android target');
    }
    final triple = switch (code.targetArchitecture) {
      Architecture.arm64 => 'aarch64-linux-android',
      Architecture.arm => 'armv7-linux-androideabi',
      Architecture.x64 => 'x86_64-linux-android',
      _ => throw UnsupportedError('Unsupported Android architecture'),
    };
    final library = input.packageRoot.resolve(
      'android-libs/$triple/liblivekit_ffi.so',
    );
    if (!File.fromUri(library).existsSync()) {
      throw StateError('Missing source-built Android library for $triple');
    }
    output.dependencies.add(library);
    output.assets.code.add(
      CodeAsset(
        package: input.packageName,
        name: 'uniffi:livekit_ffi',
        linkMode: DynamicLoadingBundled(),
        file: library,
      ),
    );
  });
}
