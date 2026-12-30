import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/core/instance/openpak_policy.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/well_known_fixture.dart';

WellKnownFluxerResponse _cached() => wellKnownFixture(
  api: OpenPakPolicy.api,
  gateway: OpenPakPolicy.gateway,
  media: InstanceEndpoints.defaultMedia,
  staticCdn: InstanceEndpoints.defaultStaticCdn,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(InstanceEndpoints.resetToDefaults);

  for (final cached in [false, true]) {
    test(
      'closed route overrides discovery and explicit retry restores it (cached=$cached)',
      () async {
        final adapter = _StaticJsonAdapter(
          jsonDecode(jsonEncode(_cached().toJson())) as Map<String, dynamic>,
        )..status = 410;
        final container = ProviderContainer(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            authTokenStorageProvider.overrideWithValue(MapAuthTokenStorage()),
            fluxerDioProvider.overrideWithValue(
              Dio(BaseOptions(baseUrl: OpenPakPolicy.api))
                ..httpClientAdapter = adapter,
            ),
          ],
        );
        addTearDown(container.dispose);
        if (cached) {
          container
              .read(activeInstanceProvider.notifier)
              .applySnapshot(
                InstanceConfigSnapshot.officialDefault().withWellKnown(
                  _cached(),
                ),
              );
        }
        container.read(wellKnownProvider);
        await pumpEventQueue();
        final closed = container.read(wellKnownProvider);
        expect(closed.isLoading, isFalse);
        expect(isCommunityRouteClosed(closed.error), isTrue);
        expect(adapter.requests, 1);
        adapter.status = 200;
        await container.read(wellKnownProvider.notifier).refresh(silent: false);
        expect(adapter.requests, 2);
        expect(
          container.read(wellKnownProvider).requireValue.endpoints.gateway,
          OpenPakPolicy.gateway,
        );
        adapter.status = 503;
        await container.read(wellKnownProvider.notifier).refresh();
        expect(container.read(wellKnownProvider).hasError, isFalse);
        await container.read(wellKnownProvider.notifier).refresh(silent: false);
        expect(container.read(wellKnownProvider).hasError, isTrue);
        expect(
          isCommunityRouteClosed(container.read(wellKnownProvider).error),
          isFalse,
        );
      },
    );
  }

  test(
    'stale well-known fetch does not overwrite the active instance media CDN',
    () async {
      const String selfHostedMedia = 'https://chat.example/media';
      final Completer<void> officialStarted = Completer<void>();
      final Completer<void> releaseOfficial = Completer<void>();
      final _HostWellKnownAdapter adapter = _HostWellKnownAdapter(
        official: wellKnownFixture(
          api: OpenPakPolicy.api,
          gateway: OpenPakPolicy.gateway,
          media: InstanceEndpoints.defaultMedia,
          staticCdn: InstanceEndpoints.defaultStaticCdn,
          selfHosted: false,
        ),
        selfHosted: wellKnownFixture(
          api: OpenPakPolicy.api,
          gateway: OpenPakPolicy.gateway,
          media: selfHostedMedia,
          staticCdn: 'https://chat.example/static',
        ),
        officialStarted: officialStarted,
        releaseOfficial: releaseOfficial,
      );

      final ProviderContainer container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          authTokenStorageProvider.overrideWithValue(MapAuthTokenStorage()),
          fluxerDioProvider.overrideWith((Ref ref) {
            return Dio(BaseOptions(baseUrl: ref.watch(fluxerBaseUrlProvider)))
              ..httpClientAdapter = adapter;
          }),
        ],
      );
      addTearDown(container.dispose);

      unawaited(container.read(wellKnownProvider.future));
      await officialStarted.future;

      container
          .read(activeInstanceProvider.notifier)
          .applySnapshot(
            const InstanceConfigSnapshot(
              apiBaseUrl: 'https://community.openpak.org/api',
              gatewayUrl: OpenPakPolicy.gateway,
              displayDomain: OpenPakPolicy.host,
            ),
          );

      await container.read(wellKnownProvider.future);
      expect(InstanceEndpoints.media, selfHostedMedia);

      releaseOfficial.complete();
      await Future<void>.delayed(Duration.zero);
      expect(InstanceEndpoints.media, selfHostedMedia);
    },
  );

  test('decodes a well-known payload without the premium fields', () async {
    final Map<String, dynamic> payload =
        jsonDecode(
              jsonEncode(
                wellKnownFixture(
                  api: OpenPakPolicy.api,
                  gateway: OpenPakPolicy.gateway,
                  media: 'https://chat.example/media',
                  staticCdn: 'https://chat.example/static',
                ).toJson(),
              ),
            )
            as Map<String, dynamic>;
    final Map<String, dynamic> features =
        Map<String, dynamic>.from(payload['features'] as Map)
          ..remove('premium_enabled')
          ..remove('stripe_serviceable');
    final Map<String, dynamic> appPublic = Map<String, dynamic>.from(
      payload['app_public'] as Map,
    );
    appPublic['branding'] = Map<String, dynamic>.from(
      appPublic['branding'] as Map,
    )..remove('premium_product_name');
    payload['features'] = features;
    payload['app_public'] = appPublic;

    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        authTokenStorageProvider.overrideWithValue(MapAuthTokenStorage()),
        fluxerDioProvider.overrideWith((Ref ref) {
          return Dio(BaseOptions(baseUrl: ref.watch(fluxerBaseUrlProvider)))
            ..httpClientAdapter = _StaticJsonAdapter(payload);
        }),
      ],
    );
    addTearDown(container.dispose);

    final WellKnownFluxerResponse built = await container.read(
      wellKnownProvider.future,
    );
    expect(built.features.premiumEnabled, isFalse);
    expect(built.features.stripeServiceable, isFalse);
    expect(built.appPublic.branding.premiumProductName, 'Plutonium');

    await container.read(wellKnownProvider.notifier).refresh(silent: false);
    expect(container.read(wellKnownProvider).hasError, isFalse);
    expect(
      container.read(wellKnownProvider).requireValue.features.premiumEnabled,
      isFalse,
    );
  });

  test('a cached discovery document is refreshed after launch', () async {
    const String privacyUrl = 'https://chat.example/privacy';
    final Map<String, dynamic> payload =
        jsonDecode(
              jsonEncode(
                wellKnownFixture(
                  api: OpenPakPolicy.api,
                  gateway: OpenPakPolicy.gateway,
                  media: 'https://chat.example/media',
                  staticCdn: 'https://chat.example/static',
                ).toJson(),
              ),
            )
            as Map<String, dynamic>;
    final Map<String, dynamic> appPublic = Map<String, dynamic>.from(
      payload['app_public'] as Map,
    );
    appPublic['legal'] = <String, dynamic>{
      'terms_url': null,
      'privacy_url': privacyUrl,
    };
    payload['app_public'] = appPublic;

    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        authTokenStorageProvider.overrideWithValue(MapAuthTokenStorage()),
        fluxerDioProvider.overrideWith((Ref ref) {
          return Dio(BaseOptions(baseUrl: ref.watch(fluxerBaseUrlProvider)))
            ..httpClientAdapter = _StaticJsonAdapter(payload);
        }),
      ],
    );
    addTearDown(container.dispose);
    container
        .read(activeInstanceProvider.notifier)
        .applySnapshot(
          InstanceConfigSnapshot.officialDefault().withWellKnown(_cached()),
        );

    expect(container.read(refreshedActiveInstanceProvider).privacyUrl, isNull);
    await container.read(wellKnownProvider.future);
    await pumpEventQueue();

    expect(
      container.read(refreshedActiveInstanceProvider).privacyUrl,
      privacyUrl,
    );
  });
}

class _StaticJsonAdapter implements HttpClientAdapter {
  _StaticJsonAdapter(this.payload);

  final Map<String, dynamic> payload;
  int status = 200;
  int requests = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests++;
    if (status != 200) {
      return ResponseBody.fromString(
        'Unavailable',
        status,
        headers: {
          Headers.contentTypeHeader: ['text/plain'],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode(payload),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _HostWellKnownAdapter implements HttpClientAdapter {
  _HostWellKnownAdapter({
    required this.official,
    required this.selfHosted,
    required this.officialStarted,
    required this.releaseOfficial,
  });

  final WellKnownFluxerResponse official;
  final WellKnownFluxerResponse selfHosted;
  final Completer<void> officialStarted;
  final Completer<void> releaseOfficial;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final bool isOfficial = options.baseUrl == OpenPakPolicy.api;
    if (isOfficial) {
      if (!officialStarted.isCompleted) {
        officialStarted.complete();
      }
      await releaseOfficial.future;
    }
    return ResponseBody.fromString(
      jsonEncode((isOfficial ? official : selfHosted).toJson()),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
