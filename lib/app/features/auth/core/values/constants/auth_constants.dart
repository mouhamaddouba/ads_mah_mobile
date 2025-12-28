final class AuthConstants {
  const AuthConstants._();

  static const weakPasswordLength = 8;
  static const mediumPasswordLength = 16;
  static const strongPasswordLength = 20;
  static const pinCodeLength = 6;
  static const userBioMaxCharacters = 1000;
  static const resendCodeExpirationSeconds = 60 * 10;
  static const userPeriodicUpdateIntervalSeconds = 60;
  static const profilePictureFileMaxSizeMegaBytes = 9;
}