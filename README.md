# OpenPak Community

Standalone Android client and Linux development build for the OpenPak community at community.openpak.org.
[Report mobile bugs](https://github.com/openpak/community-mobile/issues) or
[contact OpenPak](https://openpak.org/help) for account help. Please keep
private conversations, account details and device tokens out of issues.

On a first sign-in, Community keeps checking the connection in the background.
After eight seconds it offers a localized connection hint and **Retry**.
If automatic retries run out while offline, reconnecting restarts the check
while the sign-in screen is open. A closed server still requires manual retry.
Retry restarts discovery on the OpenPak server. It never switches servers or
clears a saved account. To test the delayed prompt and its cleanup, run
`flutter test test/features/auth/presentation/widgets/community_connecting_test.dart`.

This is an independent fork of Fluxer Flutter stable 788a0da. See LICENSE
and the third-party notices for attribution. Companion is a separate app.

To build the Android UnifiedPush variant, clone with submodules, install
Flutter 3.50.2, JDK 21, the Android SDK and Rust with rustup, and run
`bash tool/fdroid/build.sh`. Run `python3 tool/check_support.py` after rebases.
The support check also scans localized labels, including inflected brand names.
Keep the literal file name `fluxer-verification` in the four domain verification
labels. The downloaded file and the server's expected path must match.
See the [catalogue build notes](tool/fdroid/README.md) for native dependencies
and review steps. The public checkout includes Android listing metadata.
The private release automation and its Ruby dependencies are excluded.

On Android, the default Community launcher icon shows two overlapping speech bubbles. The adaptive and themed versions use the same vector mark.
Android notification icons use a single-color copy with tighter padding.
Keep the resource name `ic_stat_fluxer` for existing Android and Flutter
notification handlers. After changing `openpak_community_mark.xml`, run
`python3 tool/build_notification_icon.py` to update the notification icon.

Community Settings uses OpenPak’s privacy policy and terms even when
self-hosted discovery omits both links. The Flutter phone and desktop
menus share these destinations. Give feedback opens OpenPak Help and
What’s new opens the official Updates channel. Run
`flutter test test/features/settings/openpak_links_test.dart` after
changing discovery or navigation.

Linux shows OpenPak in the title bar. The default login and lock screens
use the OpenPak wordmark. Settings and the offline fallback use the same
two speech bubbles as Android. Quit from the tray before relaunching after
a Linux update so the old window is not restored.

## Development

The package name is `org.openpak.community`. Community uses OpenPak sign-in.
Never commit account credentials, private signing files or local configuration.
To check service binding after dependency resolution run `dart tool/check_openpak.dart`.
Run `flutter test test/features/settings/openpak_links_test.dart` for the
settings links. The open Android build uses UnifiedPush. New registrations prefer the embedded OpenPak
distributor. A saved distributor still takes priority.

For a selected Android distributor, **Settings → Notifications →
Distributor → Retry** requests a fresh endpoint and renews the active
account registration even if the address and keys match the local cache.
The app checks the selected distributor and player again while waiting.
The picker stays open when the refresh fails. Verify with
`flutter test -j1 test/core/push/community_distributor_test.dart test/core/push/unified_push_registration_logic_test.dart`.
A successful registration does not verify end-to-end notification delivery.

### Delayed Android notifications

The Android notification plugin keeps the highest acknowledged message ID
for up to 512 account and channel pairs. It checks these markers again
after a process restart so a delayed DM does not reopen a read alert.
The cache contains identifiers only, uses Android Keystore encryption and
lives in the app's no-backup directory. Clearing all delivered alerts on
sign-out clears the markers. If storage is unavailable, the in-memory
checks still apply until the process exits.

Run `NotificationReadMarkersTest` in the Android app's debug unit tests.
On a disposable device, receive a message with the app closed, read it
from a second session and wait for the notification to disappear. After
the process exits, replay the event in a controlled fixture and verify
that a newer message alone triggers a fresh alert.

## Community language checks

After generating localizations, run the board tests with a single worker.

```sh
flutter test -j1 test/features/forum/community_boards_test.dart test/features/forum/community_event_details_test.dart test/features/forum/openpak_language_test.dart test/features/chat/lobby_dashboard_test.dart
```

Check one and multiple games after filtering. Keep both month arrows on the
same row when the localized month wraps. Check live event labels, the public
sharing preview and the copy confirmation without publishing a post.

Check the Android message preview switch, its device-wide privacy notice
and its error text in the same eleven languages. Run the notification tests
with a single worker after generating the translations.

```sh
flutter test -j1 test/core/push/openpak_preview_test.dart test/core/push/notification_tap_account_test.dart test/core/push/unified_push_account_index_test.dart
```

With a test account, check that a private alert opens the intended message
without including its text in the tap payload. Repeat with previews enabled.
After signing out, a delayed alert for that account should stay silent.

## Attribution

Based on Fluxer Flutter stable 788a0da91f6743b3cb5c0efe364731b84b8faace,
modified by OpenPak for its own service, account flow, notifications, channel
views and branding. See LICENSE, LICENSE-APPSTORE-EXCEPTION and assets/licenses.
OpenPak maintains and supports this build.

### Built-in Android notification delivery

The embedded distributor connects to push.openpak.org over HTTPS while
registered. Android shows an ongoing connection notification. Registration
topics are random, stored outside device backups and removed on unregister.
The app's UnifiedPush connector handles decryption. A new endpoint needs a
matching sender route. Changing the provider must use a fresh registration,
never a rewritten endpoint. Test with an empty selection, a saved external
provider and alerts off. Confirm the last unregister stops the service.

### Android release verification

After merging the release source, push a new `fdroid-community-vYYYY.M.N`
tag matching the Android version properties and catalogue recipe. The tag
builds its exact commit on three isolated
GitHub runners. The build jobs have read-only repository access. They use the
F-Droid build recipe, verify the media libraries, scan the packages and check
the version, ABI, Android permissions and localized labels. The ARM64 job
also compares the source archive with the Git trees of the app and both
submodules, including symlinks and executable modes.

Only an independently verified set of unsigned artifacts is eligible for
signing. The manual signing workflow is pinned to the reviewed 2027.1.3
artifacts and environment. Review the run, tag, digests and access policy
again before preparing a new signing job. Branch updates do not build APKs.
