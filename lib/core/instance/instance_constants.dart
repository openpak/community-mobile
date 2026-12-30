import 'package:fluxer_app/core/instance/openpak_policy.dart';

abstract final class InstanceConstants {
  static const int apiCodeVersion = 1;
  static const String defaultApiBaseUrl = OpenPakPolicy.api;
  static const String defaultGatewayUrl = OpenPakPolicy.gateway;
  static const String defaultInstanceInputUrl = OpenPakPolicy.host;
  static const String canaryApiBaseUrl = 'https://community.openpak.org/api/v1';
  static const String canaryInstanceInputUrl = 'community.openpak.org';
  static const String defaultTermsUrl = 'https://openpak.org/terms';
  static const String defaultPrivacyUrl = 'https://openpak.org/privacy';
  static const String helpCenterUrl = 'https://docs.openpak.org/';
  static const String defaultProductName = 'OpenPak Community';
  static const String defaultPremiumProductName = 'Plutonium';
  static const int maxRecentInstances = 5;

  static const Set<String> officialInstanceHosts = <String>{
    'fluxer.app',
    'web.fluxer.app',
    'canary.fluxer.app',
    'web.canary.fluxer.app',
    'fluxer.com',
    'web.fluxer.com',
    'canary.fluxer.com',
    'web.canary.fluxer.com',
  };
}
