import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/push_provider_guard.dart';
import 'package:fluxer_app/features/chat/data/attachment_gallery_source.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_gallery_controller.dart';

void main() {
  test('Play attachment panel never reads the device gallery', () async {
    var reads = 0;
    final container = ProviderContainer(
      overrides: [
        attachmentGallerySourceProvider.overrideWith((ref) {
          reads++;
          throw StateError('Unexpected device gallery access');
        }),
      ],
    );
    addTearDown(container.dispose);
    final state = container.listen(
      attachmentGalleryControllerProvider,
      (_, _) {},
    );
    container.read(attachmentGalleryControllerProvider.notifier)
      ..onAppResumed()
      ..handleScroll();
    await container.pump();
    expect(state.read().loading, isFalse);
    expect(state.read().items, isEmpty);
    expect(state.read().hasMore, isFalse);
    expect(reads, 0);
  }, skip: !PushProviderGuard.isFirebaseMessaging);
}
