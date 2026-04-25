import 'dart:async';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";

import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/routing/register_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../../generic/location_selector/domain/entities/location_models.dart';
import '../../domain/entities/auth_user_data.dart';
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

  void step05Next({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await register(
      onFailure: onFailure,
    );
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

  Future<void> register({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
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

    if (state.isRegistering) {
      return;
    }

    state = state.copyWith(
      isRegistering: true,
    );

    try {
      final apiCaller = ref.read(
        apiCallerProvider,
      );
      await apiCaller.postFormData(
        url: AppUrls.register,
        token: '',
        data: FormData.fromMap(
          {
            'email': state.user.email,
            'pinCode': state.pinCode,
            'personalTitle': state.user.personalTitle.key,
            'firstName': state.user.firstName,
            'lastName': state.user.lastName,
            'dateOfBirth': state.user.formattedDateOfBirth,
            'username': state.user.username,
            'bio': state.user.bio,
            'governorateId': state.user.governorate?.id,
            'cityId': state.user.city?.id,
            'areaId': state.user.area?.id,
            'address': state.user.residenceLocation,
            'password': state.password,
            'confirmPassword': state.passwordConfirm,
          },
        ),
        onSuccess: (
          dynamic data,
        ) async {
          final authService = ref.read(
            authServiceProvider,
          );
          // var newMessage = message;
          // if (message == 'emailExists') {
          //   newMessage = ref
          //       .read(
          //         appLocalizationsProvider,
          //       )
          //       .emailAlreadyExists;
          // }

          await authService.login(
            email: state.user.email,
            password: state.password,
            onSuccess: (
              isTwoFactorAuthenticationRequired,
              message,
            ) async {
              ref.router.pop();
              ref.registerToDashboard();
            },
            onFailure: (
              String message,
              DialogTypeEnum dialogTypeEnum,
            ) async {
              // ref.registerToLogin();
              ref.router.pop();

              state = state.copyWith(
                isRegistering: false,
              );
            },
          );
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

  void updateLocationSelection({
    required LocationSelection selection,
  }) {
    state = state.copyWith(
      locationSelection: selection,
    );
    updateUser(
      user: state.user.copyWith(
        governorate: selection.governorate,
        city: selection.city,
        area: selection.area,
        residenceLocation: selection.fullAddress,
      ),
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
