import 'package:ads_mah_mobile/app/features/auth/core/values/constants/auth_constants.dart';

final class AppValidationUtils {
  const AppValidationUtils._();

  static bool isEmailValid({
    required String email,
  }) =>
      email.isNotEmpty &&
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(
        email,
      );

  /// Allows optional +, digits, spaces, dashes, parentheses
  static bool isPhoneNumberValid({
    required String phone,
  }) =>
      phone.isNotEmpty &&
      RegExp(r'^\+?[\d\s\-\(\)]{7,15}$').hasMatch(
        phone,
      );

  static bool isUsernameValid({
    required String username,
  }) =>
      username.isNotEmpty;

  static bool isFirstNameValid({
    required String firstName,
  }) =>
      firstName.isNotEmpty;

  static bool isLastNameValid({
    required String lastName,
  }) =>
      lastName.isNotEmpty;

  static bool isResidenceLocationValid({
    required String residenceLocation,
  }) =>
      true;

  static bool isBioValid({
    required String bio,
  }) =>
      true;

  /// 18 years old or more
  static bool isDateOfBirthValid({
    required DateTime dateOfBirth,
  }) {
    final today = DateTime.now();
    final cutoff = DateTime(
      today.year - 18,
      today.month,
      today.day,
    );

    final dobLocal = DateTime(
      dateOfBirth.year,
      dateOfBirth.month,
      dateOfBirth.day,
    );

    return dobLocal.isBefore(
          cutoff,
        ) ||
        dobLocal.isAtSameMomentAs(
          cutoff,
        );
  }

  static bool isPasswordValid({
    required String password,
  }) =>
      password.length >= AuthConstants.weakPasswordLength;
}