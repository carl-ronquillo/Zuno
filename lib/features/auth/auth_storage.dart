import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const String _secureSessionKey = 'zuno.supabase.session';

/// Custom Supabase auth storage implementing the Remember-me contract:
/// - ON: persists session in [FlutterSecureStorage] (Android Keystore).
/// - OFF: keeps session in RAM only so a cold restart requires login.
final class ZunoAuthStorage extends LocalStorage {
  ZunoAuthStorage({FlutterSecureStorage? secureStorage})
    : _secureStorage =
          secureStorage ??
          const FlutterSecureStorage(aOptions: AndroidOptions());

  final FlutterSecureStorage _secureStorage;
  bool _rememberMe = true;
  String? _memorySession;

  bool get rememberMe => _rememberMe;

  Future<void> setRememberMe(bool remember) async {
    _rememberMe = remember;
    if (!remember) {
      await _secureStorage.delete(key: _secureSessionKey);
    } else if (_memorySession != null) {
      await _secureStorage.write(
        key: _secureSessionKey,
        value: _memorySession!,
      );
    }
  }

  @override
  Future<void> initialize() async {
    final saved = await _secureStorage.read(key: _secureSessionKey);
    if (saved != null && saved.isNotEmpty) {
      _memorySession = saved;
      _rememberMe = true;
    }
  }

  @override
  Future<String?> accessToken() async {
    if (_memorySession != null) {
      return _memorySession;
    }
    if (!_rememberMe) {
      return null;
    }
    final saved = await _secureStorage.read(key: _secureSessionKey);
    _memorySession = saved;
    return saved;
  }

  @override
  Future<bool> hasAccessToken() async {
    final token = await accessToken();
    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> persistSession(String persistSessionString) async {
    _memorySession = persistSessionString;
    if (_rememberMe) {
      await _secureStorage.write(
        key: _secureSessionKey,
        value: persistSessionString,
      );
    } else {
      await _secureStorage.delete(key: _secureSessionKey);
    }
  }

  @override
  Future<void> removePersistedSession() async {
    _memorySession = null;
    await _secureStorage.delete(key: _secureSessionKey);
  }
}

/// Password policy enforced client-side alongside Supabase Auth min length.
/// Minimum 8 characters (recommends 10+), rejects common weak passwords,
/// and computes a 0..4 strength score.
abstract final class ZunoPasswordPolicy {
  static const int minLength = 8;
  static const int recommendedLength = 10;

  static const Set<String> _commonPasswords = <String>{
    '12345678',
    '123456789',
    '1234567890',
    'password',
    'password1',
    'password123',
    'qwerty123',
    'qwertyuiop',
    'iloveyou',
    'admin123',
    'admin1234',
    'welcome1',
    'welcome123',
    'letmein123',
    'football',
    'baseball',
    'basketball',
    'monkey123',
    'dragon123',
    'sunshine',
    'princess',
    'starwars',
    'superman',
    'trustno1',
    'passw0rd',
    'p@ssword',
    'p@ssw0rd',
    'changeme',
    '11111111',
    '00000000',
    '87654321',
    'abcdefgh',
    'abcd1234',
    'zuno1234',
    'workout1',
    'fitness1',
    'gym12345',
  };

  /// Returns a plain error message if invalid, or null if acceptable.
  static String? validate(String password) {
    if (password.length < minLength) {
      return 'Use at least $minLength characters ($recommendedLength+ recommended).';
    }
    if (_commonPasswords.contains(password.toLowerCase())) {
      return 'That password is too common. Pick a stronger phrase.';
    }
    return null;
  }

  /// Score from 0 (weak) to 4 (strong).
  static int strengthScore(String password) {
    if (password.isEmpty || validate(password) != null) {
      return 0;
    }
    var score = 1;
    if (password.length >= recommendedLength) {
      score++;
    }
    final hasLower = RegExp(r'[a-z]').hasMatch(password);
    final hasUpper = RegExp(r'[A-Z]').hasMatch(password);
    final hasDigit = RegExp(r'[0-9]').hasMatch(password);
    final hasSymbol = RegExp(r'[^a-zA-Z0-9]').hasMatch(password);
    final classes = [
      hasLower,
      hasUpper,
      hasDigit,
      hasSymbol,
    ].where((matched) => matched).length;
    if (classes >= 3) {
      score++;
    }
    if (password.length >= 14 || classes == 4) {
      score++;
    }
    return score.clamp(0, 4);
  }

  static String strengthLabel(int score) {
    return switch (score) {
      0 => 'TOO WEAK',
      1 => 'WEAK',
      2 => 'FAIR',
      3 => 'GOOD',
      _ => 'STRONG',
    };
  }
}
