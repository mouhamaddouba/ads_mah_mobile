import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/login_ui_state.dart';

class LoginController extends AutoDisposeNotifier<LoginUiState> {
  @override
  LoginUiState build() {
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

  LoginUiState _onInit() => LoginUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required String phoneNumber,
    required String email,
    required String password,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    // state = state.copyWith(
    //   phoneNumberOrEmail: email,
    //   password: password,
    // );

    // if (state.phoneNumberOrEmail.isNotEmpty && state.password.isNotEmpty) {
    //   login(
    //     onFailure: onFailure,
    //   );
    // }
  }

  void login({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    // final version = await AppPackageUtils.version;
    //
    // final byEmail = state.phoneNumberOrEmail.contains(
    //   '@',
    // );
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
    // if (state.password.isEmpty) {
    //   validationMessage += '${localizations.passwordRequired} \n';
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
    // final email = byEmail ? state.phoneNumberOrEmail : '';
    // final phoneNumber = !byEmail ? '${state.phoneNumberOrEmail.countryCode}${state.phoneNumberOrEmail}' : '';
    //
    // final authDeviceIdService = ref.read(
    //   authDeviceIdServiceProvider,
    // );
    //
    // final deviceId = await authDeviceIdService.read();

    state = state.copyWith(
      isLoggingIn: true,
    );

    /// region Implementing direct api call here
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.postFormData(
      url: AppUrls.login,
      token: '',
      data: FormData.fromMap(
        {
          'email': state.user.email,
          'password': state.password,
          'pinCode': '',
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        // result = data as String;
        // result.log();
        //
        // final authService = ref.read(
        //   authServiceProvider,
        // );
        //
        // await authService.afterLoggedIn(
        //   authData: AuthData(
        //     user: AuthUserData.defaultObject().copyWith(
        //       email: email,
        //     ),
        //     tokens: AuthTokensData.defaultObject().copyWith(
        //       token: result,
        //     ),
        //   ),
        // );
        //
        // final authNextStepService = ref.read(
        //   authNextStepServiceProvider,
        // );
        //
        // await authNextStepService.process(
        //   onSuccess: () async {
        //     ref.toDashboard();
        //   },
        //   onFailure: (
        //     Failure failure,
        //   ) async {
        //     state = state.copyWith(
        //       isLoading: false,
        //     );
        //
        //     onFailure(
        //       failure.message,
        //       DialogTypeEnum.error,
        //     );
        //   },
        // );

        ref.toDashboard();

        return;
      },
      onError: (
        String? key,
        String message,
      ) async {
        // result = 'Login failed for some reason key: $key, message: $message';
        // result.log();

        state = state.copyWith(
          isLoggingIn: false,
        );

        // if (failure.key == AuthErrors.emailNotConfirmedKey || failure.key == AuthErrors.phoneNumberNotConfirmedKey) {
        //   _resendCode(
        //     byEmail: byEmail,
        //     onFailure: onFailure,
        //   );
        // } else {
        await onFailure(
          message,
          DialogTypeEnum.error,
        );
        // }
        return;
      },
    );

    /// endregion Implementing direct api call here

    /// region Original login via loginUseCase
    // final loginUseCase = ref.read(
    //   authLoginUseCaseProvider,
    // );
    //
    // final result = await loginUseCase.call(
    //   login_use_case.Params(
    //     email: email,
    //     phoneNumber: phoneNumber,
    //     password: state.password,
    //     byEmail: byEmail,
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
    //   (DataState<AuthData> dataState) async {
    //     final authService = ref.read(
    //       authServiceProvider,
    //     );
    //     await authService.afterLoggedIn(
    //       authData: dataState.data,
    //     );
    //
    //     // final isClient = await authService.isClient;
    //     // if (!isClient) {
    //     //   state = state.copyWith(
    //     //     isLoading: false,
    //     //   );
    //     //
    //     //   return onFailure(
    //     //     localizations.youDoNotHaveSufficientPermissionsToAccessTheApplication,
    //     //     DialogTypeEnum.error,
    //     //   );
    //     // }
    //
    //     final authNextStepService = ref.read(
    //       authNextStepServiceProvider,
    //     );
    //     await authNextStepService.process(
    //       onSuccess: () async {
    //         ref.toDashboard();
    //       },
    //       onFailure: (
    //         Failure failure,
    //       ) async {
    //         state = state.copyWith(
    //           isLoading: false,
    //         );
    //
    //         onFailure(
    //           failure.message,
    //           DialogTypeEnum.error,
    //         );
    //       },
    //     );
    //   },
    // );
    /// endregion Original login via loginUseCase
  }

  void loginAsGuest({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    // final authDeviceIdService = ref.read(
    //   authDeviceIdServiceProvider,
    // );
    //
    // final deviceId = await authDeviceIdService.read();
    //
    // state = state.copyWith(
    //   isLoading: true,
    // );
    //
    // final loginAsGuestUseCase = ref.read(
    //   authLoginAsGuestUseCaseProvider,
    // );
    //
    // final result = await loginAsGuestUseCase.call(
    //   login_as_guest.Params(
    //     deviceId: deviceId,
    //   ),
    // );
    //
    // result.fold(
    //   (Failure failure) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //     );
    //   },
    //   (DataState<AuthData> dataState) async {
    //     final authService = ref.read(
    //       authServiceProvider,
    //     );
    //
    //     await authService.afterLoggedIn(
    //       authData: dataState.data,
    //     );
    //
    //     final authNextStepService = ref.read(
    //       authNextStepServiceProvider,
    //     );
    //     await authNextStepService.process(
    //       onSuccess: () async {
    //         ref.toDashboard();
    //       },
    //       onFailure: (Failure failure) async {
    //         state = state.copyWith(
    //           isLoading: false,
    //         );
    //
    //         onFailure(
    //           failure.message,
    //           DialogTypeEnum.error,
    //         );
    //       },
    //     );
    //   },
    // );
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

  void isFullScreenEnabledPasswordVisibility() {
    state = state.copyWith(
      isPasswordShown: !state.isPasswordShown,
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
//         password: state.password,
//       );
//     },
//   );
// }

  ///endregion Private functions
}