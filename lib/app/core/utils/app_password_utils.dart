final class AppPasswordUtils {
  const AppPasswordUtils._();

  /// 1 weak, 2 medium, 3 strong, 0 empty password
  static int getPasswordStrength({
    required String password,
  }) {
    if (password.isEmpty) {
      return 0;
    }

    if (password.length <= 5) {
      return 1;
    } else if (password.length <= 10) {
      return 2;
    } else {
      return 3;
    }
  }
}