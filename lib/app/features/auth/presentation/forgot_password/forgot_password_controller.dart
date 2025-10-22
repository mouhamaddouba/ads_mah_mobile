import 'dart:async';

import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/routing/forgot_password_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_forgot_password_use_case_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../../../core/utils/app_password_utils.dart';
import '../../core/values/constants/auth_errors.dart';
import '../../core/values/enums/auth_forgot_password_step_enum.dart';
import '../../core/values/enums/auth_purpose_enum.dart';
import '../../domain/use_cases/auth_forgot_password_use_case.dart';
import '../../domain/use_cases/auth_resend_confirm_code_use_case.dart' as resend_use_case;
import '../../providers/auth_resend_confirm_code_use_case_provider.dart';
import 'ui/forgot_password_ui_state.dart';

class ForgotPasswordController extends AutoDisposeNotifier<ForgotPasswordUiState> {
  @override
  ForgotPasswordUiState build() {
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

  ForgotPasswordUiState _onInit() => ForgotPasswordUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void step01Next() async {
    final sent = await sendCode(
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

  void step01Back() {
    ref.forgotPasswordToLogin();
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
    state = ForgotPasswordUiState.defaultObj();
    goToPreviousStep();
  }

  void step03Next() async {
    final hasResetPassword = await resetPassword(
      onFailure: (
        message,
        dialogTypeEnum,
      ) async {},
    );

    if (hasResetPassword) {
      goToNextStep();
    }
  }

  void step03Back() {
    state = ForgotPasswordUiState.defaultObj();
    goToStep(
      stepOrder: 1,
    );
  }

  void step04Next() {
    ref.forgotPasswordToLogin();
  }

  void step04Back() {
    goToPreviousStep();
  }

  void goToStep({
    required int stepOrder,
  }) {
    state = state.copyWith(
      step: AuthForgotPasswordStepEnum.values[stepOrder - 1],
    );
  }

  void goToNextStep() {
    final currentStepOrder = AuthForgotPasswordStepEnum.values.indexOf(
          state.step,
        ) +
        1;

    if (currentStepOrder < AuthForgotPasswordStepEnum.values.length) {
      goToStep(
        stepOrder: currentStepOrder + 1,
      );
    }
  }

  void goToPreviousStep() {
    final currentStepOrder = AuthForgotPasswordStepEnum.values.indexOf(
          state.step,
        ) +
        1;

    if (currentStepOrder > 1) {
      goToStep(
        stepOrder: currentStepOrder - 1,
      );
    }
  }

  void forgotPassword(// {
      // required Future<void> Function(
      //   String message,
      //   DialogTypeEnum dialogTypeEnum,
      // ) onFailure,
      // }
      ) async {
    /// region Original forgotPassword
    // final forgotPasswordUseCase = ref.read(
    //   authForgotPasswordUseCaseProvider,
    // );
    //
    // final byEmail = state.phoneNumberOrEmail.contains(
    //   '@',
    // );
    //
    // final email = byEmail ? state.phoneNumberOrEmail : '';
    // final phoneNumber = !byEmail ? '${state.phoneNumberOrEmail.countryCode}${state.phoneNumberOrEmail}' : '';
    //
    // final localizations = ref.read(
    //   appLocalizationsProvider,
    // );
    //
    // var validationMessage = '';
    //
    // if (state.phoneNumberOrEmail.isEmpty) {
    //   validationMessage += '${localizations.phoneNumberOrEmailRequired} \n';
    // }
    //
    // if (validationMessage.isNotEmpty) {
    //   await onFailure(
    //     validationMessage.trim(),
    //     DialogTypeEnum.warning,
    //   );
    //
    //   return;
    // }
    //
    // state = state.copyWith(
    //   isLoading: true,
    // );
    //
    // final result = await forgotPasswordUseCase.call(
    //   Params(
    //     phoneNumber: phoneNumber,
    //     email: email,
    //     byEmail: byEmail,
    //   ),
    // );
    //
    // result.fold(
    //   (Failure failure) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //     );
    //
    //     if (failure.key == AuthErrors.emailNotConfirmedKey || failure.key == AuthErrors.phoneNumberNotConfirmedKey) {
    //       _resendCode(
    //         byEmail: byEmail,
    //         onFailure: onFailure,
    //       );
    //     } else {
    //       await onFailure(
    //         failure.message,
    //         DialogTypeEnum.error,
    //       );
    //     }
    //   },
    //   (DataState<Unit> dataState) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //     );
    //
    //     ref.toResetPassword(
    //       phoneNumberOrEmail: byEmail ? email : phoneNumber,
    //     );
    //   },
    // );
    /// endregion Original forgotPassword
  }

  Future<bool> resetPassword({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    bool hasResetPassword = false;

    state = state.copyWith(
      isResettingPassword: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.postFormData(
      url: AppUrls.resetPassword,
      token: '',
      data: FormData.fromMap(
        {
          'email': state.phoneNumberOrEmail,
          'password': state.newPassword,
          'pincode': state.pincode,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        state = state.copyWith(
          isResettingPassword: false,
        );

        hasResetPassword = true;
      },
      onError: (
        String? key,
        String message,
      ) async {
        state = state.copyWith(
          isResettingPassword: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );

    return hasResetPassword;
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

    final phoneNumberOrEmail = state.phoneNumberOrEmail;

    state = state.copyWith(
      // isEmailExists: false,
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
          'email': phoneNumberOrEmail,
          'purpose': AuthOneTimePasswordPurposeEnum.resetPassword.key,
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
          // isEmailExists: false,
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

    final phoneNumberOrEmail = state.phoneNumberOrEmail;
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
          'email': phoneNumberOrEmail,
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

  void _startCodeResendTimer({
    required int seconds,
  }) {
    state.copyWith(
      isCodeResendTimerActive: true,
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
            isCodeResendTimerActive: remainingSeconds > 0,
            remainingCodeResendTimerSeconds: remainingSeconds,
          );
        } else {
          timer.cancel();
        }
      },
      // )
    );
  }

  void updatePhoneNumberOrEmail({
    required String phoneNumberOrEmail,
  }) {
    if (phoneNumberOrEmail == state.phoneNumberOrEmail) {
      return;
    }

    final isPhoneNumberOrEmailValid =
        // AppValidationUtils.isPhoneNumberValid(
        //   phone: phoneNumberOrEmail,
        // ) ||
        AppValidationUtils.isEmailValid(
      email: phoneNumberOrEmail,
    );

    state = state.copyWith(
      phoneNumberOrEmail: phoneNumberOrEmail,
      isPhoneNumberOrEmailValid: isPhoneNumberOrEmailValid,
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

  void updateNewPassword({
    required String newPassword,
  }) {
    if (newPassword == state.newPassword) {
      return;
    }

    state = state.copyWith(
      newPassword: newPassword,
      isNewPasswordValid: AppValidationUtils.isPasswordValid(
        password: newPassword,
      ),
      isNewPasswordRepeatedCorrectly: newPassword == state.newPasswordConfirm,
      newPasswordStrength: AppPasswordUtils.getPasswordStrength(
        password: newPassword,
      ),
    );
  }

  void updateNewPasswordConfirm({
    required String newPasswordConfirm,
  }) {
    if (newPasswordConfirm == state.newPasswordConfirm) {
      return;
    }

    state = state.copyWith(
      newPasswordConfirm: newPasswordConfirm,
      isNewPasswordRepeatedCorrectly: newPasswordConfirm == state.newPassword,
    );
  }

  void isFullScreenEnabledNewPasswordVisibility() {
    state = state.copyWith(
      isNewPasswordShown: !state.isNewPasswordShown,
    );
  }

  void isFullScreenEnabledNewPasswordConfirmVisibility() {
    state = state.copyWith(
      isNewPasswordConfirmShown: !state.isNewPasswordConfirmShown,
    );
  }

  ///endregion Events

  ///region Private functions

  Future<void> _resendCode({
    required bool byEmail,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final useCase = ref.read(
      authResendConfirmCodeUseCaseProvider,
    );

    final email = byEmail ? state.phoneNumberOrEmail : '';
    final phoneNumber = !byEmail ? '${state.phoneNumberOrEmail.countryCode}${state.phoneNumberOrEmail}' : '';

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    ref.showLoading(
      title: localizations.yourAccountIsNotConfirmed,
      description: localizations.sendingConfirmationCode,
    );

    final result = await useCase.call(
      resend_use_case.Params(
        email: email,
        phoneNumber: phoneNumber,
        byEmail: byEmail,
      ),
    );

    result.fold(
      (Failure failure) async {
        ref.hideLoading();

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Unit> dataState) {
        ref.hideLoading();

        ref.toConfirmAccount(
          phoneNumber: phoneNumber,
          email: email,
        );
      },
    );
  }

  ///endregion Private functions
}