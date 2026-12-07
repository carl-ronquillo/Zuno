/// Runtime environment values supplied via `--dart-define-from-file=env/prod.json`.
///
/// Only [supabaseUrl] and [supabaseAnonKey] are permitted to ship in the client.
/// Never place service-role keys or AI provider keys in Dart code or env files
/// bundled with the app.
final class AppEnv {
  const AppEnv._({required this.supabaseUrl, required this.supabaseAnonKey});

  factory AppEnv.fromDefines() {
    return const AppEnv._(
      supabaseUrl: String.fromEnvironment('SUPABASE_URL'),
      supabaseAnonKey: String.fromEnvironment('SUPABASE_ANON_KEY'),
    );
  }

  /// Constructor for unit tests.
  const AppEnv.test({required this.supabaseUrl, required this.supabaseAnonKey});

  final String supabaseUrl;
  final String supabaseAnonKey;

  /// Returns true when both Supabase keys are present and the URL uses HTTPS.
  bool get isConfigured =>
      supabaseUrl.isNotEmpty &&
      supabaseAnonKey.isNotEmpty &&
      isValidHttpsEndpoint(supabaseUrl);

  /// Rejects non-HTTPS endpoints in code (Security Checklist #19).
  static bool isValidHttpsEndpoint(String rawUrl) {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null) {
      return false;
    }
    return uri.scheme == 'https' && uri.host.isNotEmpty;
  }

  /// Throws [StateError] if [supabaseUrl] is populated with a non-HTTPS URL.
  void assertTransportSecurity() {
    if (supabaseUrl.isNotEmpty && !isValidHttpsEndpoint(supabaseUrl)) {
      throw StateError(
        'Insecure SUPABASE_URL rejected: endpoint must use HTTPS.',
      );
    }
  }
}
