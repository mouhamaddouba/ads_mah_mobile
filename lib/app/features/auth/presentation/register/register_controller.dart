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
import '../../../../core/utils/app_validation_utils.dart';
import '../../core/values/enums/auth_personal_title_enum.dart';
import '../../domain/entities/auth_user_data.dart';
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
    goToNextStep();
  }

  void step02Next() async {
    goToNextStep();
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
        String message,
        DialogTypeEnum dialogTypeEnum,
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

  Future<bool> register({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    bool registered = false;

    // final localizations = ref.read(
    //   appLocalizationsProvider,
    // );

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

    final formattedDateOfBirth = state.user.dateOfBirth!.toUtc().toString().toDate(
          formatType: DateTimeTypeEnum.dateFormat06,
        );

    state = state.copyWith(
      isRegistering: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    try {
      await apiCaller.postFormData(
        url: AppUrls.register,
        token: '',
        data: FormData.fromMap(
          {
            'email': state.user.email,
            'password': state.password,
            'pinCode': state.pinCode,
            'personalTitle': state.user.personalTitle.key,
            'firstName': state.user.firstName,
            'lastName': state.user.lastName,
            'dateOfBirth': formattedDateOfBirth,
            'username': state.user.username,
            'bio': state.user.bio,
            'address': state.user.residenceLocation,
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
    } catch (e) {
      state = state.copyWith(
        isRegistering: false,
      );
    }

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

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
