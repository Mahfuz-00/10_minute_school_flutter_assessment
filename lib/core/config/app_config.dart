/// Fixed knobs for the mock backend and the notice board behaviour.
abstract final class AppConfig {
  /// The brief asks for a 5 second mock delay so skeletons stay visible.
  static const Duration loadDelay = Duration(seconds: 5);

  /// Writes stay quick so optimistic updates feel instant.
  static const Duration saveDelay = Duration(milliseconds: 650);

  static const String noticesPath = '/notices';
  static const String mockNoticesAsset = 'assets/mock/notices.json';

  static const String readFlagsStorageKey = 'notices.read_flags.v1';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
