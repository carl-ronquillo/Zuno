import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const String _dbKeyStorageName = 'zuno.sqlcipher.key';

/// Generates once and stores the 256-bit SQLCipher encryption key in
/// Android Keystore via [FlutterSecureStorage].
final class DbKeyStore {
  DbKeyStore({FlutterSecureStorage? storage})
    : _storage =
          storage ?? const FlutterSecureStorage(aOptions: AndroidOptions());

  final FlutterSecureStorage _storage;

  Future<String> getOrCreateKeyHex() async {
    final existing = await _storage.read(key: _dbKeyStorageName);
    if (existing != null && existing.length == 64) {
      return existing;
    }
    final rng = Random.secure();
    final bytes = List<int>.generate(32, (_) => rng.nextInt(256));
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    await _storage.write(key: _dbKeyStorageName, value: hex);
    return hex;
  }
}
