import 'dart:async';

import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_purpose_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/utils/app_package_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_roles_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/routing/register_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_device_id_service_provider.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../../../core/utils/app_password_utils.dart';
import '../../../../core/utils/app_validation_utils.dart';
import '../../core/values/enums/auth_personal_title_enum.dart';
import '../../domain/use_cases/auth_register_use_case.dart';
import '../../providers/auth_register_use_case_provider.dart';
import 'ui/register_ui_state.dart';

class RegisterController extends AutoDisposeNotifier<RegisterUiState> {
  @override
  RegisterUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  RegisterUiState _onInit() => RegisterUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events
  void step01Next() async {
    final sent = await sendCode(
      // seconds: AppConstants.resendCodeExpirationSeconds,
      seconds: AppConstants.resendCodeExpirationSeconds,
      onFailure: (
        message,
        dialogTypeEnum,
      ) async {},
    );

    if (sent) {
      goToNextStep();
    }
  }

  void step02Next() async {
    final verified = await verifyCode(
      onFailure: (
        message,
        dialogTypeEnum,
      ) async {},
    );

    if (verified) {
      goToNextStep();
    }
  }

  void step02Back() {
    state = RegisterUiState.defaultObj();
    goToPreviousStep();
  }

  void step03Next() {
    goToNextStep();
  }

  void step03Back() {
    state = RegisterUiState.defaultObj();
    goToStep(
      stepOrder: 1,
    );
  }

  void step04Next() {
    goToNextStep();
  }

  void step04Back() {
    goToPreviousStep();
  }

  void step05Next() async {
    final registered = await register(
      onFailure: (
        message,
        dialogTypeEnum,
      ) async {},
    );

    if (registered) {
      ref.registerToLogin();
    }
  }

  void step05Back() {
    goToPreviousStep();
  }

  void goToStep({
    required int stepOrder,
  }) {
    state = state.copyWith(
      step: AuthRegisterStepEnum.values[stepOrder - 1],
    );
  }

  void goToNextStep() {
    final currentStepOrder = AuthRegisterStepEnum.values.indexOf(
          state.step,
        ) +
        1;

    if (currentStepOrder < AuthRegisterStepEnum.values.length) {
      goToStep(
        stepOrder: currentStepOrder + 1,
      );
    }
  }

  void goToPreviousStep() {
    final currentStepOrder = AuthRegisterStepEnum.values.indexOf(
          state.step,
        ) +
        1;

    if (currentStepOrder > 1) {
      goToStep(
        stepOrder: currentStepOrder - 1,
      );
    }
  }

  Future<bool> sendCode({
    required int seconds,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    bool sent = false;
    if (state.isCodeResendTimerActive) {
      return sent;
    }

    final email = state.email;

    state = state.copyWith(
      isEmailExists: false,
      isEmailConfirmed: false,
      isSendingPincode: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.postFormData(
      url: AppUrls.otp,
      token: '',
      data: FormData.fromMap(
        {
          'email': email,
          'purpose': AuthPurposeEnum.signup.key,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        state = state.copyWith(
          isSendingPincode: false,
        );

        _startCodeResendTimer(
          seconds: seconds,
        );

        sent = true;
      },
      onError: (
        String? key,
        String message,
      ) async {
        state = state.copyWith(
          isEmailExists: false,
          isSendingPincode: false,
        );

        // NEEDS TO BE FIXED LATER
        if (message is Map<String, dynamic>) {
          print("it is a map");
          print(message);
          print(message.toString());
        }

        if (message is int) {
          print("it is a int");
          print(message);
          print(message.toString());
        }

        if (message is String) {
          print("it is a string");
          print(message);
          print(message.toString());
        }

        // if (key != null) {
        //   key.runtimeType.log();
        // }

        // if (key == 'emailExists' || message.contains('emailExists')) {
        //   // Email exists 422
        //   state = state.copyWith(
        //     isEmailExists: true,
        //     isSendingPincode: false,
        //   );
        // } else {
        //   // Other failure
        //   state = state.copyWith(
        //     isEmailExists: false,
        //     isSendingPincode: false,
        //   );
        // }

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );

    return sent;
  }

  Future<bool> verifyCode({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    bool verified = false;

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final email = state.email;
    final pincode = state.pincode;

    var validationMessage = '';

    if (state.pincode.isEmpty) {
      validationMessage += '${localizations.confirmCodeRequired} \n';
    }

    if (state.pincode.isEmpty) {
      validationMessage += '${localizations.confirmCodeRequired} \n';
    }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return verified;
    }

    state = state.copyWith(
      isConfirmingEmail: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.postFormData(
      url: AppUrls.verify,
      token: '',
      data: FormData.fromMap(
        {
          'email': email,
          'token': pincode,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        if (data is Map<String, dynamic> && data[AppConstants.status] == true) {
          // _stopCodeResendTimer();
          state = state.copyWith(
            isConfirmingEmail: false,
            // remainingCodeResendTimerSeconds: 0,
            isEmailConfirmed: true,
          );

          verified = true;
        } else {
          state = state.copyWith(
            isConfirmingEmail: false,
            isEmailConfirmed: false,
          );
        }
      },
      onError: (
        String? key,
        String message,
      ) async {
        state = state.copyWith(
          isConfirmingEmail: false,
          isEmailConfirmed: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );

    return verified;
  }

  void _stopCodeResendTimer() {
    // state.codeResendTimer.cancel();
  }

  void _startCodeResendTimer({
    required int seconds,
  }) {
    state.copyWith(
      isCodeResendTimerGoing: true,
      remainingCodeResendTimerSeconds: seconds,
    );

    // state = state.copyWith(
    //     codeResendTimer:
    Timer.periodic(
      const Duration(
        seconds: 1,
      ),
      (timer) {
        final remainingSeconds = seconds - timer.tick;

        if (remainingSeconds >= 0) {
          state = state.copyWith(
            isCodeResendTimerGoing: remainingSeconds > 0,
            remainingCodeResendTimerSeconds: remainingSeconds,
          );
        } else {
          timer.cancel();
        }
      },
      // )
    );
  }

  Future<bool> register({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    bool registered = false;

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    // var validationMessage = '';
    //
    // if (state.username.isEmpty) {
    //   validationMessage += '${localizations.nameRequired} \n';
    // }
    //
    // if (state.email.isEmpty) {
    //   validationMessage += '${localizations.emailRequired} \n';
    // }
    //
    // if (state.phoneNumberInfo.phoneNumber.isEmpty) {
    //   validationMessage += '${localizations.phoneNumberRequired} \n';
    // }
    //
    // if (state.password.isEmpty) {
    //   validationMessage += '${localizations.passwordRequired} \n';
    // }
    //
    // if (validationMessage.isNotEmpty) {
    //   onFailure(
    //     validationMessage.trim(),
    //     DialogTypeEnum.warning,
    //   );
    //
    //   return registered;
    // }

    // final version = await AppPackageUtils.version;
    //
    // final authDeviceIdService = ref.read(
    //   authDeviceIdServiceProvider,
    // );
    //
    // final deviceId = const Uuid().v4();
    //
    // await authDeviceIdService.save(
    //   deviceId: deviceId,
    // );

    final personalTitle = AuthPersonalTitleEnum.values[state.genderIsMale ? 0 : 1].key;

    final formattedDateOfBirth = state.dateOfBirth.toUtc().toString().toDate(
          formatType: DateTimeTypeEnum.dateFormat06,
        );

    state = state.copyWith(
      isRegistering: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.postFormData(
      url: AppUrls.register,
      token: '',
      data: FormData.fromMap(
        {
          'email': state.email,
          'password': state.password,
          'pinCode': state.pincode,
          'personalTitle': personalTitle,
          'firstName': state.firstName,
          'lastName': state.lastName,
          'dateOfBirth': formattedDateOfBirth,
          'username': state.username,
          'bio': state.bio,
          'address': state.residenceLocation,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        state = state.copyWith(
          isRegistering: false,
        );

        registered = true;
      },
      onError: (
        String? key,
        String message,
      ) async {
        state = state.copyWith(
          isRegistering: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );

    return registered;

    /// region Original register via registerUseCase
    // final registerUseCase = ref.read(
    //   authRegisterUseCaseProvider,
    // );
    //
    // final result = await registerUseCase.call(
    //   Params(
    //     username: state.username,
    //     email: state.email,
    //     countryCode: state.phoneNumberInfo.countryCode,
    //     phoneNumber: state.phoneNumberInfo.text,
    //     password: state.password,
    //     role: state.role,
    //     deviceId: deviceId,
    //     usedAppVersion: version,
    //   ),
    // );
    //
    // result.fold(
    //   (Failure failure) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //     );
    //
    //     onFailure(
    //       failure.message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    //   (DataState<Unit> dataState) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //     );
    //
    //     final settingsService = ref.read(
    //       settingsServiceProvider,
    //     );
    //     final generalSettings = settingsService.general;
    //
    //     if (!generalSettings.emailConfirmationRequired && !generalSettings.phoneNumberConfirmationRequired) {
    //       // ref.toLogin(
    //       //   phoneNumber: state.phoneNumberInfo.text,
    //       //   email: state.email,
    //       //   password: state.password,
    //       // );
    //
    //       return;
    //     }
    //
    //     ref.toConfirmAccount(
    //       phoneNumber: state.phoneNumberInfo.text,
    //       email: state.email,
    //       password: state.password,
    //     );
    //   },
    // );
    /// endregion Original register via registerUseCase
  }

  void isFullScreenEnabledPasswordVisibility() {
    state = state.copyWith(
      isPasswordShown: !state.isPasswordShown,
    );
  }

  void isFullScreenEnabledPasswordConfirmVisibility() {
    state = state.copyWith(
      isPasswordConfirmShown: !state.isPasswordConfirmShown,
    );
  }

  void updatePhoneNumber({
    required PhoneNumberInfo phoneNumberInfo,
  }) {
    if (phoneNumberInfo == state.phoneNumberInfo) {
      return;
    }

    state = state.copyWith(
      phoneNumberInfo: phoneNumberInfo,
    );
  }

  void updateEmail({
    required String email,
  }) {
    if (email == state.email) {
      return;
    }

    state = state.copyWith(
      email: email,
      isEmailValid: AppValidationUtils.isEmailValid(
        email: email,
      ),
    );
  }

  void updatePincode({
    required String pincode,
  }) {
    if (pincode == state.pincode) {
      return;
    }

    state = state.copyWith(
      pincode: pincode,
    );
  }

  void updateGenderIsMale({
    required bool genderIsMale,
  }) {
    if (genderIsMale == state.genderIsMale) {
      return;
    }

    state = state.copyWith(
      genderIsMale: genderIsMale,
    );
  }

  void updateUsername({
    required String username,
  }) {
    if (username == state.username) {
      return;
    }

    state = state.copyWith(
      username: username,
      isUsernameValid: AppValidationUtils.isUsernameValid(
        username: username,
      ),
    );
  }

  void updateFirstName({
    required String firstName,
  }) {
    if (firstName == state.firstName) {
      return;
    }

    state = state.copyWith(
      firstName: firstName,
      isFirstNameValid: AppValidationUtils.isFirstNameValid(
        firstName: firstName,
      ),
    );
  }

  void updateLastName({
    required String lastName,
  }) {
    if (lastName == state.lastName) {
      return;
    }

    state = state.copyWith(
      lastName: lastName,
      isLastNameValid: AppValidationUtils.isLastNameValid(
        lastName: lastName,
      ),
    );
  }

  void updateDateOfBirth({
    required DateTime dateOfBirth,
  }) {
    if (dateOfBirth == state.dateOfBirth) {
      return;
    }

    state = state.copyWith(
      dateOfBirth: dateOfBirth,
      isDateOfBirthPicked: true,
      isDateOfBirthValid: AppValidationUtils.isDateOfBirthValid(
        dateOfBirth: dateOfBirth,
      ),
    );
  }

  void updateBio({
    required String bio,
  }) {
    if (bio == state.bio) {
      return;
    }

    state = state.copyWith(
      bio: bio,
      isBioValid: AppValidationUtils.isBioValid(
        bio: bio,
      ),
    );
  }

  void updateResidenceLocation({
    required String residenceLocation,
  }) {
    if (residenceLocation == state.residenceLocation) {
      return;
    }

    state = state.copyWith(
      residenceLocation: residenceLocation,
      isResidenceLocationValid: AppValidationUtils.isResidenceLocationValid(
        residenceLocation: residenceLocation,
      ),
    );
  }

  void updatePassword({
    required String password,
  }) {
    if (password == state.password) {
      return;
    }

    state = state.copyWith(
      password: password,
      isPasswordValid: AppValidationUtils.isPasswordValid(
        password: password,
      ),
      isPasswordRepeatedCorrectly: password == state.passwordConfirm,
      passwordStrength: AppPasswordUtils.getPasswordStrength(
        password: password,
      ),
    );
  }

  void updatePasswordConfirm({
    required String passwordConfirm,
  }) {
    if (passwordConfirm == state.passwordConfirm) {
      return;
    }

    state = state.copyWith(
      passwordConfirm: passwordConfirm,
      isPasswordRepeatedCorrectly: passwordConfirm == state.password,
    );
  }

  void updateRole({
    required String value,
  }) {
    if (value == state.role) {
      return;
    }

    state = state.copyWith(
      role: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}