import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_package_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/routing/confirm_account_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_device_id_service_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_reset_password_use_case_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/constants/auth_constants.dart';
import '../../domain/use_cases/auth_forgot_password_use_case.dart' as forgot_password;
import '../../domain/use_cases/auth_reset_password_use_case.dart' as reset_password;
import '../../providers/auth_forgot_password_use_case_provider.dart';
import 'ui/reset_password_ui_state.dart';

class ResetPasswordController extends AutoDisposeNotifier<ResetPasswordUiState> {
  @override
  ResetPasswordUiState build() {
    ///region Lifecycle

    final state = _onInit();

    startTimer(
      seconds: AuthConstants.resendCodeExpirationSeconds,
    );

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

  ResetPasswordUiState _onInit() => const ResetPasswordUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String phoneNumberOrEmail,
  }) {
    state = state.copyWith(
      phoneNumberOrEmail: phoneNumberOrEmail,
    );
  }

  void isFullScreenEnabledNewPasswordVisibility() {
    state = state.copyWith(
      isNewPasswordShown: !state.isNewPasswordShown,
    );
  }

  void isFullScreenEnabledConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordShown: !state.isConfirmPasswordShown,
    );
  }

  void updateConfirmationCode({
    required String confirmationCode,
  }) {
    if (confirmationCode == state.confirmationCode) {
      return;
    }

    state = state.copyWith(
      confirmationCode: confirmationCode,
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
    );
  }

  void updateConfirmPassword({
    required String confirmPassword,
  }) {
    if (confirmPassword == state.confirmPassword) {
      return;
    }

    state = state.copyWith(
      confirmPassword: confirmPassword,
    );
  }

  void startTimer({
    required int seconds,
  }) {
    Timer.periodic(
      const Duration(
        seconds: 1,
      ),
      (timer) {
        final remainingSeconds = seconds - timer.tick;

        if (remainingSeconds >= 0) {
          state = state.copyWith(
            remainingSeconds: remainingSeconds,
          );
        } else {
          timer.cancel();
        }
      },
    );
  }

  void resetPassword({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final resetPasswordUseCase = ref.read(
      authResetPasswordUseCaseProvider,
    );

    final byEmail = state.phoneNumberOrEmail.contains(
      '@',
    );

    final email = byEmail ? state.phoneNumberOrEmail : '';
    final phoneNumber = !byEmail ? state.phoneNumberOrEmail : '';

    final localization = ref.read(
      appLocalizationsProvider,
    );

    var validationMessage = '';

    if (state.confirmationCode.isEmpty) {
      validationMessage += '${localization.confirmCodeRequired} \n';
    }

    if (state.newPassword.isEmpty) {
      validationMessage += '${localization.passwordRequired} \n';
    }

    if (state.confirmPassword.isEmpty) {
      validationMessage += '${localization.confirmPasswordRequired} \n';
    }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    if (state.newPassword != state.confirmPassword) {
      await onFailure(
        localization.passwordFieldsDoNotEqual,
        DialogTypeEnum.warning,
      );

      return;
    }

    final version = await AppPackageUtils.version;

    final authDeviceIdService = ref.read(
      authDeviceIdServiceProvider,
    );

    final deviceId = await authDeviceIdService.read();

    state = state.copyWith(
      isResettingPassword: true,
    );

    final result = await resetPasswordUseCase.call(
      reset_password.Params(
        email: email,
        phoneNumber: phoneNumber,
        byEmail: byEmail,
        code: state.confirmationCode,
        newPassword: state.newPassword,
        deviceId: deviceId,
        usedAppVersion: version,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isResettingPassword: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Unit> dataState) async {
        state = state.copyWith(
          isResettingPassword: false,
        );

        ref.toLogin();
      },
    );
  }

  void forgotPassword({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final forgotPasswordUseCase = ref.read(
      authForgotPasswordUseCaseProvider,
    );

    final byEmail = state.phoneNumberOrEmail.contains(
      '@',
    );

    final email = byEmail ? state.phoneNumberOrEmail : '';
    final phoneNumber = !byEmail ? '${state.phoneNumberOrEmail.countryCode}${state.phoneNumberOrEmail}' : '';

    state = state.copyWith(
      isResendingCode: true,
    );

    final result = await forgotPasswordUseCase.call(
      forgot_password.Params(
        phoneNumber: phoneNumber,
        email: email,
        byEmail: byEmail,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isResendingCode: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Unit> dataState) async {
        state = state.copyWith(
          isResendingCode: false,
        );
      },
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
