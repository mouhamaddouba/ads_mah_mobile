import 'dart:async';

import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../core/values/enums/auth_purpose_enum.dart';
import 'ui/verification_ui_state.dart';

class VerificationController extends AutoDisposeNotifier<VerificationUiState> {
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

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void sendCode({
    required String email,
    required AuthOneTimePasswordPurposeEnum purpose,
    required int resendSeconds,
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isCodeResendTimerActive) {
      return;
    }

    state = state.copyWith(
      // isEmailExists: false,
      isEmailVerified: false,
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
          'purpose': purpose.key,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        state = state.copyWith(
          isSendingPincode: false,
        );

        _startCodeResendTimer(
          seconds: resendSeconds,
        );

        await onSuccess();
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
  }

  void verifyCode({
    required String email,
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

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
    }

    state = state.copyWith(
      isVerifyingEmail: true,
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
          'token': state.pincode,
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

          await onSuccess();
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

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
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