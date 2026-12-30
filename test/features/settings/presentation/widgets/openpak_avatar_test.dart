import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/openpak_avatar.dart';
import 'package:image/image.dart' as img;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('preserves accepted PNG and JPEG files byte for byte', () async {
    final source = img.Image(width: 20, height: 12);
    for (final bytes in [img.encodePng(source), img.encodeJpg(source)]) {
      expect(await prepareOpenPakAvatar(bytes), same(bytes));
    }
  });

  test('static WebP becomes PNG with transparency intact', () async {
    final bytes = base64Decode(
      'UklGRh4AAABXRUJQVlA4TBEAAAAvAQAAEA8wyDEM8x84MqL/AQA=',
    );
    final png = img.decodePng(await prepareOpenPakAvatar(bytes))!;
    expect((png.width, png.height), (2, 1));
    expect(png.getPixel(0, 0).a, 255);
    expect(png.getPixel(1, 0).a, 0);
  });

  test('skipping the crop on a static GIF produces a small PNG', () async {
    final bytes = base64Decode(
      'R0lGODlhAQABAIAAAAAAAP///ywAAAAAAQABAAACAUwAOw==',
    );
    final png = img.decodePng(await prepareOpenPakAvatar(bytes))!;
    expect((png.width, png.height), (1, 1));
  });

  test(
    'long sides and large files fit the profile limits without distortion',
    () async {
      final tall = img.encodePng(img.Image(width: 256, height: 4097));
      final wide = img.encodePng(img.Image(width: 1024, height: 256));
      final large = Uint8List(4 * 1024 * 1024 + 1)..setAll(0, wide);
      for (final (source, w, h) in [(tall, 32, 512), (large, 512, 128)]) {
        final result = await prepareOpenPakAvatar(source);
        expect(result.length, lessThanOrEqualTo(4 * 1024 * 1024));
        final png = img.decodePng(result)!;
        expect((png.width, png.height), (w, h));
      }
    },
  );

  test('invalid and animated input cannot become a profile edit', () async {
    final frames = img.Image(width: 8, height: 8)
      ..addFrame(img.Image(width: 8, height: 8));
    for (final source in [Uint8List(0), Uint8List(10), img.encodeGif(frames)]) {
      await expectLater(
        prepareOpenPakAvatar(source),
        throwsA(isA<Exception>()),
      );
    }
  });
}
