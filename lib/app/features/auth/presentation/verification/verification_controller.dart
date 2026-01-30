import 'dart:async';

import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../core/values/enums/auth_one_time_password_purpose_enum.dart';
import 'ui/verification_ui_state.dart';

class VerificationController extends AutoDisposeNotifier<VerificationUiState> {
  Timer? _codeResendTimer;

  @override
  VerificationUiState build() {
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

  VerificationUiState _onInit() => VerificationUiState.defaultObj();

  void _onDispose() {
    _codeResendTimer?.cancel();
  }

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required String email,
    required bool isMessageWithCheckSpam,
    required AuthOneTimePasswordPurposeEnum purpose,
    required int resendSeconds,
    required void Function()? onCodeSent,
    required void Function()? onCodeNotSent,
    required void Function(
      String pinCode,
    )? onVerified,
    required void Function()? onNotVerified,
    required void Function()? onBack,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      email: email,
      isMessageWithCheckSpam: isMessageWithCheckSpam,
      purpose: purpose,
      resendSeconds: resendSeconds,
      onCodeSent: onCodeSent,
      onCodeNotSent: onCodeNotSent,
      onVerified: onVerified,
      onNotVerified: onNotVerified,
      onBack: onBack,
    );

    await sendCode(
      onFailure: onFailure,
    );
  }

  Future<void> sendCode({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isCodeResendTimerActive || state.isSendingPinCode) {
      return;
    }

    state = state.copyWith(
      // isEmailExists: false,
      isEmailVerified: false,
      isSendingPinCode: true,
      isPinCodeSent: false,
    );

    try {
      final apiCaller = ref.read(
        apiCallerProvider,
      );
      await apiCaller.postFormData(
        url: AppUrls.otp,
        token: '',
        data: FormData.fromMap(
          {
            'email': state.email,
            'purpose': state.purpose.key,
          },
        ),
        onSuccess: (
          dynamic data,
        ) async {
          state = state.copyWith(
            isSendingPinCode: false,
            isPinCodeSent: true,
          );

          _startCodeResendTimer(
            seconds: state.resendSeconds,
          );

          state.onCodeSent?.call();
        },
        onError: (
          String? key,
          String message,
        ) async {
          state = state.copyWith(
            // isEmailExists: false,
            isSendingPinCode: false,
            isPinCodeSent: false,
          );

          await onFailure(
            message,
            DialogTypeEnum.error,
          );

          state.onCodeNotSent?.call();
        },
      );
    } catch (e) {
      state = state.copyWith(
        // isEmailExists: false,
        isSendingPinCode: false,
        isPinCodeSent: false,
      );
    }
  }

  Future<void> verifyCode() async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    var validationMessage = '';

    if (state.pinCode.isEmpty) {
      validationMessage += '${localizations.confirmCodeRequired} \n';
    }

    if (state.pinCode.isEmpty) {
      validationMessage += '${localizations.confirmCodeRequired} \n';
    }

    if (validationMessage.isNotEmpty) {
      state.onNotVerified?.call();
    }

    state = state.copyWith(
      isVerifyingEmail: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    try {
      await apiCaller.postFormData(
        url: AppUrls.verify,
        token: '',
        data: FormData.fromMap(
          {
            'email': state.email,
            'token': state.pinCode,
          },
        ),
        onSuccess: (
          dynamic data,
        ) async {
          if (data is Map<String, dynamic> && data[AppConstants.status] == true) {
            // _stopCodeResendTimer();
            state = state.copyWith(
              isVerifyingEmail: false,
              // remainingCodeResendTimerSeconds: 0,
              isEmailVerified: true,
            );

            state.onVerified?.call(
              state.pinCode,
            );
          } else {
            state = state.copyWith(
              isVerifyingEmail: false,
              isEmailVerified: false,
            );
          }
        },
        onError: (
          String? key,
          String message,
        ) async {
          state = state.copyWith(
            isVerifyingEmail: false,
            isEmailVerified: false,
          );

          state.onNotVerified?.call();
        },
      );
    } catch (e) {
      state = state.copyWith(
        isVerifyingEmail: false,
        isEmailVerified: false,
      );
    }
  }

  void _startCodeResendTimer({
    required int seconds,
  }) {
    _codeResendTimer?.cancel();

    state = state.copyWith(
      isCodeResendTimerActive: true,
      remainingCodeResendTimerSeconds: seconds,
    );

    _codeResendTimer = Timer.periodic(
      const Duration(
        seconds: 1,
      ),
      (
        Timer _timer,
      ) {
        final remainingSeconds = state.remainingCodeResendTimerSeconds - 1;

        if (remainingSeconds > 0) {
          state = state.copyWith(
            remainingCodeResendTimerSeconds: remainingSeconds,
          );
        } else {
          _codeResendTimer?.cancel();
          state = state.copyWith(
            isCodeResendTimerActive: false,
            remainingCodeResendTimerSeconds: 0,
          );
        }
      },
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

  ///endregion Events

  ///region Private functions

// Future<void> _resendCode({
//   required bool byEmail,
//   required Future<void> Function(
//     String message,
//     DialogTypeEnum dialogTypeEnum,
//   ) onFailure,
// }) async {
//   final useCase = ref.read(
//     authResendConfirmCodeUseCaseProvider,
//   );
//
//   final email = byEmail ? state.phoneNumberOrEmail : '';
//   final phoneNumber = !byEmail ? '${state.phoneNumberOrEmail.countryCode}${state.phoneNumberOrEmail}' : '';
//
//   final localizations = ref.read(
//     appLocalizationsProvider,
//   );
//
//   ref.showLoading(
//     title: localizations.yourAccountIsNotConfirmed,
//     description: localizations.sendingConfirmationCode,
//   );
//
//   final result = await useCase.call(
//     resend_use_case.Params(
//       email: email,
//       phoneNumber: phoneNumber,
//       byEmail: byEmail,
//     ),
//   );
//
//   result.fold(
//     (Failure failure) async {
//       ref.hideLoading();
//
//       await onFailure(
//         failure.message,
//         DialogTypeEnum.error,
//       );
//     },
//     (DataState<Unit> dataState) {
//       ref.hideLoading();
//
//       ref.toConfirmAccount(
//         phoneNumber: phoneNumber,
//         email: email,
//       );
//     },
//   );
// }

  ///endregion Private functions
}
