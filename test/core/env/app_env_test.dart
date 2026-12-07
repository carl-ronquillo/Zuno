import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/core/env/app_env.dart';

void main() {
  group('AppEnv transport security', () {
    test('accepts valid https Supabase endpoint', () {
      const env = AppEnv.test(
        supabaseUrl: 'https://example.supabase.co',
        supabaseAnonKey: 'public-anon-key-placeholder',
      );
      expect(env.isConfigured, isTrue);
      expect(env.assertTransportSecurity, returnsNormally);
    });

    test('rejects cleartext http endpoint', () {
      const env = AppEnv.test(
        supabaseUrl: 'http://example.supabase.co',
        supabaseAnonKey: 'public-anon-key-placeholder',
      );
      expect(env.isConfigured, isFalse);
      expect(env.assertTransportSecurity, throwsStateError);
    });

    test('treats empty config as unconfigured without throwing', () {
      const env = AppEnv.test(supabaseUrl: '', supabaseAnonKey: '');
      expect(env.isConfigured, isFalse);
      expect(env.assertTransportSecurity, returnsNormally);
    });
  });
}
