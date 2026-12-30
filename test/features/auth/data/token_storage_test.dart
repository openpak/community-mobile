import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';

class _Keyring extends Fake implements FlutterSecureStorage {
  String? saved;
  bool failRead = false;
  String failure = 'Libsecret error';
  int writes = 0;
  int reads = 0;
  String? writtenKey;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #write) {
      writes++;
      writtenKey = invocation.namedArguments[#key] as String;
      throw PlatformException(
        code: failure,
        message: 'secret_password_storev_sync: Timeout was reached',
      );
    }
    if (invocation.memberName == #read) {
      reads++;
      expect(invocation.namedArguments[#key], writtenKey);
      if (failRead) {
        throw PlatformException(code: 'KeyringLocked');
      }
      return Future<String?>.value(saved);
    }
    return super.noSuchMethod(invocation);
  }
}

void main() {
  late _Keyring keyring;
  late SecureAuthTokenStorage storage;
  setUp(() {
    keyring = _Keyring();
    storage = SecureAuthTokenStorage(storage: keyring);
  });
  Future<void> save() =>
      storage.saveToken(userId: 'player', token: 'new-session');
  test('a timed-out libsecret write can already be committed', () async {
    keyring.saved = 'new-session';
    await save();
    expect(keyring.writes, 1);
    expect(keyring.reads, 1);
  });
  for (final scenario in ['stale', 'missing', 'locked']) {
    test('rejects a $scenario entry after a timeout', () async {
      keyring
        ..saved = scenario == 'stale' ? 'old-session' : null
        ..failRead = scenario == 'locked';
      await expectLater(save(), throwsA(isA<AuthTokenStorageException>()));
      expect(keyring.writes, 1);
      expect(keyring.reads, 1);
    });
  }
  test('a locked keyring does not trigger a second access', () async {
    keyring
      ..failure = 'KeyringLocked'
      ..saved = 'new-session';
    await expectLater(save(), throwsA(isA<AuthTokenStorageException>()));
    expect(keyring.reads, 0);
  });
}
