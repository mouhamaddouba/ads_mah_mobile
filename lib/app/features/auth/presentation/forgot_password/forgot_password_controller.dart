import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/routing/forgot_password_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_forgot_password_use_case_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/constants/auth_errors.dart';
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

  ForgotPasswordUiState _onInit() => const ForgotPasswordUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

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

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    var validationMessage = '';

    if (state.phoneNumberOrEmail.isEmpty) {
      validationMessage += '${localizations.phoneNumberOrEmailRequired} \n';
    }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    state = state.copyWith(
      isLoading: true,
    );

    final result = await forgotPasswordUseCase.call(
      Params(
        phoneNumber: phoneNumber,
        email: email,
        byEmail: byEmail,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
        );

        if (failure.key == AuthErrors.emailNotConfirmedKey || failure.key == AuthErrors.phoneNumberNotConfirmedKey) {
          _resendCode(
            byEmail: byEmail,
            onFailure: onFailure,
          );
        } else {
          await onFailure(
            failure.message,
            DialogTypeEnum.error,
          );
        }
      },
      (DataState<Unit> dataState) async {
        state = state.copyWith(
          isLoading: false,
        );

        ref.toResetPassword(
          phoneNumberOrEmail: byEmail ? email : phoneNumber,
        );
      },
    );
  }

  void updatePhoneNumberOrEmail({
    required String phoneNumberOrEmail,
  }) {
    if (phoneNumberOrEmail == state.phoneNumberOrEmail) {
      return;
    }

    state = state.copyWith(
      phoneNumberOrEmail: phoneNumberOrEmail,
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
