import 'dart:async';

import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/routing/confirm_account_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_confirm_use_case_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_resend_confirm_code_use_case_provider.dart';
import 'package:ads_mah_mobile/app/features/settings/domain/entities/setting_general.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../core/values/constants/auth_constants.dart';
import '../../core/values/enums/auth_purpose_enum.dart';
import '../../domain/use_cases/auth_confirm_use_case.dart' as confirm_account;
import '../../domain/use_cases/auth_resend_confirm_code_use_case.dart' as resend;
import 'ui/confirm_account_ui_state.dart';

class ConfirmAccountController extends AutoDisposeNotifier<ConfirmAccountUiState> {
  @override
  ConfirmAccountUiState build() {
    ///region Lifecycle

    final state = _onInit();

    _startResendEmailTimer(
      seconds: AuthConstants.resendCodeExpirationSeconds,
    );
    _startResendPhoneNumberTimer(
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

  ConfirmAccountUiState _onInit() => ConfirmAccountUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    // required String phoneNumber,
    required String purpose,
    required String email,
    // required String password,
  }) {
    state = state.copyWith(
      // phoneNumber: phoneNumber,
      purpose: AuthOneTimePasswordPurposeEnum.values.byName(
        purpose,
      ),
      email: email,
      // password: password,
    );

    if (state.purpose == AuthOneTimePasswordPurposeEnum.register) {
      sendCode(
        byEmail: true,
        onFailure: (
          message,
          dialogTypeEnum,
        ) async {},
        seconds: 2 * 60,
      );
    }
  }

  void prepareInitialData() {
    if (state.email.isNotEmpty && state.phoneNumber.isNotEmpty) {
      // From register
      final generalSetting = _prepareGeneralSetting();

      state = state.copyWith(
        emailConfirmationRequired: generalSetting.emailConfirmationRequired,
        phoneNumberConfirmationRequired: generalSetting.phoneNumberConfirmationRequired,
      );
    } else {
      // From login
      state = state.copyWith(
        emailConfirmationRequired: state.email.isNotEmpty,
        phoneNumberConfirmationRequired: state.phoneNumber.isNotEmpty,
      );
    }
  }

  void confirm({
    required bool byEmail,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final email = state.email;
    final phoneNumber = state.phoneNumber;

    final confirmationCode = byEmail ? state.emailConfirmationCode : state.phoneNumberConfirmationCode;

    var validationMessage = '';

    if (byEmail && state.emailConfirmationCode.isEmpty) {
      validationMessage += '${localizations.confirmCodeRequired} \n';
    }

    if (!byEmail && state.phoneNumberConfirmationCode.isEmpty) {
      validationMessage += '${localizations.confirmCodeRequired} \n';
    }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    if (byEmail) {
      state = state.copyWith(
        isConfirmingEmail: true,
      );
    }

    if (!byEmail) {
      state = state.copyWith(
        isConfirmingPhoneNumber: true,
      );
    }

    /// region Implementing direct API call
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    String result = '';

    await apiCaller.postFormData(
      url: AppUrls.verify,
      token: '',
      data: FormData.fromMap(
        {
          'email': email,
          'token': state.emailConfirmationCode,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        result.log();

        if (data is Map<String, dynamic> && data[AppConstants.status] == true) {
          if (byEmail) {
            state = state.copyWith(
              isConfirmingEmail: false,
              isEmailConfirmed: true,
            );
          }

          if (!byEmail) {
            state = state.copyWith(
              isConfirmingPhoneNumber: false,
              isPhoneNumberConfirmed: true,
            );
          }

          ref.confirmAccountToRegister(
            email: email,
          );

          return;
        }

        state = state.copyWith(
          isConfirmingPhoneNumber: false,
          isConfirmingEmail: false,
        );
      },
      onError: (
        String? key,
        String message,
      ) async {
        result = 'Verify failed for some reason key: $key, message: $message';
        result.log();

        if (byEmail) {
          state = state.copyWith(
            isConfirmingEmail: false,
            isEmailConfirmed: false,
          );
        }

        if (!byEmail) {
          state = state.copyWith(
            isConfirmingPhoneNumber: false,
            isPhoneNumberConfirmed: false,
          );
        }

        await onFailure(
          message,
          DialogTypeEnum.error,
        );

        return;
      },
    );

    /// endregion Implementing direct API call

    /// region Original confirm account via useCase
    // final useCase = ref.read(
    //   authConfirmUseCaseProvider,
    // );
    //
    // final result = await useCase.call(
    //   confirm_account.Params(
    //     email: email,
    //     phoneNumber: phoneNumber,
    //     byEmail: byEmail,
    //     code: confirmationCode,
    //   ),
    // );
    //
    // result.fold(
    //   (Failure failure) async {
    //     if (byEmail) {
    //       state = state.copyWith(
    //         isConfirmingEmail: false,
    //         isEmailConfirmed: false,
    //       );
    //     }
    //
    //     if (!byEmail) {
    //       state = state.copyWith(
    //         isConfirmingPhoneNumber: false,
    //         isPhoneNumberConfirmed: false,
    //       );
    //     }
    //
    //     await onFailure(
    //       failure.message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    //   (DataState<Unit> dataState) {
    //     if (byEmail) {
    //       state = state.copyWith(
    //         isConfirmingEmail: false,
    //         isEmailConfirmed: true,
    //       );
    //     }
    //
    //     if (!byEmail) {
    //       state = state.copyWith(
    //         isConfirmingPhoneNumber: false,
    //         isPhoneNumberConfirmed: true,
    //       );
    //     }
    //   },
    // );
    /// endregion Original confirm account via useCase
  }

  void sendCode({
    required bool byEmail,
    required int seconds,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final email = state.email;
    final phoneNumber = state.phoneNumber;

    state = state.copyWith(
      isResendingEmailCode: byEmail,
      isResendingPhoneNumberCode: !byEmail,
    );

    /// region Implementing direct API call
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    String result = '';

    await apiCaller.postFormData(
      url: AppUrls.otp,
      token: '',
      data: FormData.fromMap(
        {
          'email': email,
          'purpose': state.purpose.key,
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        result = data as String;
        result.log();

        if (byEmail) {
          state = state.copyWith(
            emailConfirmationCode: result,
            isResendingEmailCode: false,
          );

          _startResendEmailTimer(
            seconds: seconds,
          );
        } else {
          state = state.copyWith(
            isResendingPhoneNumberCode: false,
          );

          _startResendPhoneNumberTimer(
            seconds: seconds,
          );
        }

        return;
      },
      onError: (
        String? key,
        String message,
      ) async {
        result = 'OTP failed for some reason key: $key, message: $message';
        result.log();

        await onFailure(
          message,
          DialogTypeEnum.error,
        );

        if (byEmail) {
          state = state.copyWith(
            isResendingEmailCode: false,
          );
        } else {
          state = state.copyWith(
            isResendingPhoneNumberCode: false,
          );
        }

        return;
      },
    );

    /// endregion Implementing direct API call

    /// region Original sendCode via useCase
    // final useCase = ref.read(
    //   authResendConfirmCodeUseCaseProvider,
    // );
    //
    // final result = await useCase.call(
    //   resend.Params(
    //     email: email,
    //     phoneNumber: phoneNumber,
    //     byEmail: byEmail,
    //   ),
    // );
    //
    // result.fold(
    //   (Failure failure) async {
    //     await onFailure(
    //       failure.message,
    //       DialogTypeEnum.error,
    //     );
    //
    //     if (byEmail) {
    //       state = state.copyWith(
    //         isResendingEmailCode: false,
    //       );
    //     } else {
    //       state = state.copyWith(
    //         isResendingPhoneNumberCode: false,
    //       );
    //     }
    //   },
    //   (DataState<Unit> dataState) {
    //     if (byEmail) {
    //       state = state.copyWith(
    //         isResendingEmailCode: false,
    //       );
    //
    //       _startResendEmailTimer(
    //         seconds: seconds,
    //       );
    //     } else {
    //       state = state.copyWith(
    //         isResendingPhoneNumberCode: false,
    //       );
    //
    //       _startResendPhoneNumberTimer(
    //         seconds: seconds,
    //       );
    //     }
    //   },
    // );
    /// endregion Original sendCode via useCase
  }

  void updateEmailConfirmationCode({
    required String emailConfirmationCode,
  }) {
    if (emailConfirmationCode == state.emailConfirmationCode) {
      return;
    }

    state = state.copyWith(
      emailConfirmationCode: emailConfirmationCode,
    );
  }

  void updatePhoneNumberConfirmationCode({
    required String phoneNumberConfirmationCode,
  }) {
    if (phoneNumberConfirmationCode == state.phoneNumberConfirmationCode) {
      return;
    }

    state = state.copyWith(
      phoneNumberConfirmationCode: phoneNumberConfirmationCode,
    );
  }

  void updateRemainingEmailTimerSeconds({
    required int remainingEmailTimerSeconds,
  }) {
    if (remainingEmailTimerSeconds == state.remainingEmailTimerSeconds) {
      return;
    }

    state = state.copyWith(
      remainingEmailTimerSeconds: remainingEmailTimerSeconds,
    );
  }

  void updateRemainingPhoneNumberTimerSeconds({
    required int remainingPhoneNumberTimerSeconds,
  }) {
    if (remainingPhoneNumberTimerSeconds == state.remainingPhoneNumberTimerSeconds) {
      return;
    }

    state = state.copyWith(
      remainingPhoneNumberTimerSeconds: remainingPhoneNumberTimerSeconds,
    );
  }

  void _startResendEmailTimer({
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
            remainingEmailTimerSeconds: remainingSeconds,
          );
        } else {
          timer.cancel();
        }
      },
    );
  }

  void _startResendPhoneNumberTimer({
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
            remainingPhoneNumberTimerSeconds: remainingSeconds,
          );
        } else {
          timer.cancel();
        }
      },
    );
  }

  String getFieldTitle() {
    final localization = ref.read(
      appLocalizationsProvider,
    );

    late String title;

    if (state.emailConfirmationRequired && state.phoneNumberConfirmationRequired) {
      title = localization.phoneNumberAfterCountryCodeOrEmail;
    }

    if (state.emailConfirmationRequired && !state.phoneNumberConfirmationRequired) {
      title = localization.email;
    }

    if (!state.emailConfirmationRequired && state.phoneNumberConfirmationRequired) {
      title = localization.phoneNumberAfterCountryCode;
    }

    return title;
  }

  ///endregion Events

  ///region Private functions

  SettingGeneral _prepareGeneralSetting() {
    final appStorage = ref.read(
      appStorageProvider,
    );

    return appStorage.read(
      key: AppStorageKeys.settingsGeneral,
      defaultValue: SettingGeneral.defaultObj(),
    );
  }

  ///endregion Private functions
}