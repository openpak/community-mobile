import 'dart:convert';

import 'configure_build.dart' as build;
import 'write_firebase_options.dart' as options;

Map<String, Object> client(String package, String key) => {
  'client_info': {
    'android_client_info': {'package_name': package},
    'mobilesdk_app_id': '1:123456:android:abc123',
  },
  'api_key': [
    {'current_key': key},
  ],
};

String generate(List<Object> clients, {String sender = '123456'}) =>
    options.communityFirebaseOptions(
      jsonEncode({
        'project_info': {
          'project_id': 'community-test',
          'project_number': sender,
        },
        'client': clients,
      }),
    );

void reject(List<Object> clients, {String sender = '123456'}) {
  try {
    generate(clients, sender: sender);
  } on Object {
    return;
  }
  throw StateError('Accepted mismatched Firebase configuration');
}

void main() {
  final profile = build.buildProfileFromName('community-play');
  if (!profile.enables(build.fcmModule) ||
      profile.enables(build.billingModule)) {
    throw StateError('Wrong Play modules');
  }
  final community = client('org.openpak.community', 'test-community');
  final staff = client('org.openpak.staff', 'test-staff');
  final companion = client('org.openpak.openpak', 'test-companion');
  final output = generate([staff, community, companion]);
  if (!output.contains("apiKey: 'test-community'") ||
      output.contains('test-staff') ||
      output.contains('test-companion')) {
    throw StateError('Incorrect client selected');
  }
  reject([staff, companion]);
  reject([community, community]);
  reject([community], sender: '987654');
  reject([client('org.openpak.community', "invalid'key")]);
  reject([client('org.openpak.community.canary', 'test-canary')]);
}
