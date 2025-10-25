import 'package:ads_mah_mobile/app/core/extensions/datetime_extensions.dart';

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
      username.length > 3;

  static bool isFirstNameValid({
    required String firstName,
  }) =>
      firstName.length > 3;

  static bool isLastNameValid({
    required String lastName,
  }) =>
      lastName.length > 3;

  static bool isResidenceLocationValid({
    required String residenceLocation,
  }) =>
      residenceLocation.length > 3;

  static bool isBioValid({
    required String bio,
  }) =>
      bio.isEmpty || bio.length > 3;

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
      password.length > 3;
}