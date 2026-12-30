import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:path/path.dart' as p;

const String _kFallbackAppUserModelId = 'org.openpak.community';

String windowsAppUserModelId() {
  try {
    final int Function(Pointer<Pointer<Utf16>>) getAumid =
        DynamicLibrary.open('shell32.dll').lookupFunction<
          Int32 Function(Pointer<Pointer<Utf16>>),
          int Function(Pointer<Pointer<Utf16>>)
        >('GetCurrentProcessExplicitAppUserModelID');
    final void Function(Pointer<Void>) free = DynamicLibrary.open('ole32.dll')
        .lookupFunction<
          Void Function(Pointer<Void>),
          void Function(Pointer<Void>)
        >('CoTaskMemFree');
    final Pointer<Pointer<Utf16>> out = calloc<Pointer<Utf16>>();
    try {
      final int result = getAumid(out);
      final Pointer<Utf16> value = out.value;
      if (result != 0 || value == nullptr) {
        return _kFallbackAppUserModelId;
      }
      try {
        final String aumid = value.toDartString();
        return aumid.isEmpty ? _kFallbackAppUserModelId : aumid;
      } finally {
        free(value.cast<Void>());
      }
    } finally {
      calloc.free(out);
    }
  } on Object {
    return _kFallbackAppUserModelId;
  }
}

@visibleForTesting
String windowsNotificationActivatorGuidFor(AppBuildEnvironment environment) {
  return switch (environment) {
    AppBuildEnvironment.stable => '33bfe255-83a8-433a-936a-f2a19a8226d8',
    AppBuildEnvironment.beta => '2cc839ec-a368-463e-9a0b-1d328c8c75b2',
    AppBuildEnvironment.canary => '615ca2e9-3059-4ce2-a66e-38044221b6cd',
  };
}

String windowsNotificationActivatorGuid() =>
    windowsNotificationActivatorGuidFor(AppBuildConfig.environment);

String? windowsNotificationIconPath() {
  final String path = p.join(
    p.dirname(Platform.resolvedExecutable),
    'data',
    'flutter_assets',
    'assets',
    'images',
    'tray',
    'stable',
    'openpak-community.png',
  );
  return File(path).existsSync() ? path : null;
}
