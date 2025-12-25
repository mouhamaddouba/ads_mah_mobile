final class AuthConstants {
  const AuthConstants._();

  static const weakPasswordLength = 6;
  static const mediumPasswordLength = 10;
  static const strongPasswordLength = 16;
  static const pinCodeLength = 6;
  static const userBioMaxCharacters = 1000;
  static const resendCodeExpirationSeconds = 5; // 60 * 2
  static const userPeriodicUpdateIntervalSeconds = 60;
  static const profilePictureFileMaxSizeMegaBytes = 9;
}