import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fluxer_app/shared/utils/image_utils.dart';

/// OpenPak accepts static PNG/JPEG up to 4 MiB and 4096 pixels per side.
/// The crop sheet also returns original picker bytes when Skip is chosen.
Future<Uint8List> prepareOpenPakAvatar(Uint8List bytes) async {
  const maxBytes = 4 * 1024 * 1024;
  if (bytes.isEmpty || ImageUtils.checkAnimated(bytes).isAnimated) {
    throw const FormatException('Expected a static image');
  }
  final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
  try {
    final descriptor = await ui.ImageDescriptor.encoded(buffer);
    try {
      final w = descriptor.width;
      final h = descriptor.height;
      final mime = ImageUtils.detectMimeType(bytes);
      if ((mime == 'image/png' || mime == 'image/jpeg') &&
          bytes.length <= maxBytes &&
          w <= 4096 &&
          h <= 4096) {
        return bytes;
      }
      // Match the largest profile rendition. Specify just one dimension
      // to preserve aspect ratio and avoid enlarging small pictures.
      final codec = await descriptor.instantiateCodec(
        targetWidth: w >= h && w > 512 ? 512 : null,
        targetHeight: h > w && h > 512 ? 512 : null,
      );
      try {
        if (codec.frameCount != 1) {
          throw const FormatException('Expected a static image');
        }
        final frame = await codec.getNextFrame();
        try {
          final png = await frame.image.toByteData(
            format: ui.ImageByteFormat.png,
          );
          if (png == null || png.lengthInBytes > maxBytes) {
            throw const FormatException('Invalid profile image');
          }
          return Uint8List.sublistView(png);
        } finally {
          frame.image.dispose();
        }
      } finally {
        codec.dispose();
      }
    } finally {
      descriptor.dispose();
    }
  } finally {
    buffer.dispose();
  }
}
