/// Switch between the real backend (talabakhon.com) and the in-app mock backend.
///
/// The mock is ON by default so every screen shows data even when the server is unreachable.
/// Run against the real server with:
///   flutter run --dart-define=USE_MOCK_API=false
abstract class AppMockConfig {
  static const bool useMockApi = bool.fromEnvironment(
    'USE_MOCK_API',
    defaultValue: true,
  );

  /// Simulated network latency, so loading states and skeletons are still visible.
  static const Duration latency = Duration(
    milliseconds: 450,
  );

  /// Demo account (also shown on the login screen while the mock is on).
  static const demoEmail = 'demo@adsmah.app';
  static const demoPassword = '12345678';
}
