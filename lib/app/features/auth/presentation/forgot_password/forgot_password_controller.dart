import 'dart:async';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";

import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/routing/forgot_password_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../core/values/enums/auth_forgot_password_step_enum.dart';
import '../../domain/entities/auth_user_data.dart';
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
    goToNextStep();
  }

  // void step01Back() {
  //   ref.forgotPasswordToLogin();
  // }

  void step02Next() async {
    goToNextStep();
  }

  void step02Back() {
    state = ForgotPasswordUiState.defaultObj();
    goToPreviousStep();
  }

  void step03Back() {
    state = ForgotPasswordUiState.defaultObj();
    goToStep(
      stepOrder: 1,
    );
  }

  void step04Next() {
    // ref.forgotPasswordToLogin();
    ref.router.pop();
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

  Future<void> resetPassword({
    required Future<void> Function(
      bool isTwoFactorAuthenticationRequired,
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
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
          'email': state.user.email,
          'password': state.password,
          'pincode': state.pinCode,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        final authService = ref.read(
          authServiceProvider,
        );
        await authService.login(
          email: state.user.email,
          password: state.password,
          onSuccess: (
            isTwoFactorAuthenticationRequired,
            message,
          ) async {
            if (isTwoFactorAuthenticationRequired) {
              await onSuccess(
                isTwoFactorAuthenticationRequired,
                'Two factor authentication required',
              );
              return;
            }

            ref.router.pop();
            ref.forgotPasswordToDashboard();
          },
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            // ref.registerToLogin();
            ref.router.pop();

            state = state.copyWith(
              isResettingPassword: false,
            );
          },
        );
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
  }

  Future<void> login2FA({
    required String pinCodeForTwoFactorAuthentication,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    await authService.login(
      email: state.user.email,
      password: state.password,
      pinCodeForTwoFactorAuthentication: pinCodeForTwoFactorAuthentication,
      onSuccess: (
        bool isTwoFactorAuthenticationRequired,
        String message,
      ) async {
        ref.router.pop();
        ref.forgotPasswordToDashboard();
      },
      onFailure: (
        String message,
        DialogTypeEnum dialogTypeEnum,
      ) async {
        state = state.copyWith(
          isResettingPassword: false,
        );

        // ref.securityToDashboard();

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> updateUser({
    required AuthUserData? user,
  }) async {
    if (user == state.user) {
      return;
    }

    state = state.copyWith(
      user: user,
    );
  }

  void updatePinCode({
    required String pinCode,
  }) {
    if (pinCode == state.pinCode) {
      return;
    }

    state = state.copyWith(
      pinCode: pinCode,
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
    );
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

  ///endregion Events

  ///region Private functions

  Future<void> _resendCode({
    required bool byEmail,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    // final useCase = ref.read(
    //   authResendConfirmCodeUseCaseProvider,
    // );

    // final email = byEmail ? state.phoneNumberOrEmail : '';
    // final phoneNumber = !byEmail ? '${state.phoneNumberOrEmail.countryCode}${state.phoneNumberOrEmail}' : '';

    // final localizations = ref.read(
    //   appLocalizationsProvider,
    // );

    // ref.showLoading(
    //   title: localizations.yourAccountIsNotConfirmed,
    //   description: localizations.sendingConfirmationCode,
    // );

    // final result = await useCase.call(
    //   resend_use_case.Params(
    //     email: email,
    //     phoneNumber: phoneNumber,
    //     byEmail: byEmail,
    //   ),
    // );

    // result.fold(
    //   (Failure failure) async {
    //     ref.hideLoading();

    //     await onFailure(
    //       failure.message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    //   (DataState<Unit> dataState) {
    //     ref.hideLoading();

    //     ref.toConfirmAccount(
    //       phoneNumber: phoneNumber,
    //       email: email,
    //     );
    //   },
    // );
  }

  ///endregion Private functions
}