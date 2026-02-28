import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/devices/domain/entities/device.dart';
import 'package:ads_mah_mobile/app/features/security/presentation/routing/security_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/graph_ql/users/graph_ql_users_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/users/graph_ql_users_queries.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../graph_ql/graph_ql_service_provider.dart';
import '../core/values/enums/security_two_factor_authentication_step_enum.dart';
import 'ui/security_ui_state.dart';

class SecurityController extends AutoDisposeNotifier<SecurityUiState> {
  @override
  SecurityUiState build() {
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

  SecurityUiState _onInit() => SecurityUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    // ref.updateLastSeenStatus();

    await _getAuthUser();
    await getConnectedDevices(
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  Future<void> _getAuthUser() async {
    final authService = ref.read(
      authServiceProvider,
    );

    final user = await authService.user;

    state = state.copyWith(
      user: user!.copyWith(),
      isLoadingUser: false,
    );
  }

  Future<void> changePassword({
    required Future<void> Function(
      bool isTwoFactorAuthenticationRequired,
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isDoingOperation;
    if (isDoingOperation) {
      return;
    }

    // ref.updateLastSeenStatus();

    state = state.copyWith(
      isChangingPassword: true,
      isCurrentPasswordWrong: false,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      path: AppUrls.authorized,
      document: GraphQLUsersQueries.checkUserPassword(
        all: true,
      ),
      variables: {
        'id': state.user.id,
        'password': state.currentPassword,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final checkUserPassword = result['checkUserPassword'];

        final status = checkUserPassword?['status'] as String?;
        final message = checkUserPassword?['message'] as String?;

        if (status == 'resultsPositive') {
          if (message == 'passwordMatches') {
            await _changePasswordHelper(
              onSuccess: onSuccess,
              onFailure: onFailure,
            );
          }
          if (message != 'passwordMatches') {
            state = state.copyWith(
              isCurrentPasswordWrong: true,
              isChangingPassword: false,
            );
          }
        }

        if (status == 'resultsNegative') {
          state = state.copyWith(
            isChangingPassword: false,
          );

          var newMessage = message;
          if (message == 'passwordDoesNotMatch') {
            newMessage = ref
                .read(
                  appLocalizationsProvider,
                )
                .passwordDoesNotMatch;
          }

          await onFailure(
            newMessage ?? 'Data error',
            DialogTypeEnum.error,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isChangingPassword: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> _changePasswordHelper({
    required Future<void> Function(
      bool isTwoFactorAuthenticationRequired,
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.updateUserPassword(
        all: true,
      ),
      variables: {
        'id': state.user.id,
        'password': state.newPassword,
      },
      onSuccess: (
        dynamic result,
      ) async {
        final updateUserPassword = result['updateUserPassword'];

        final status = updateUserPassword?['status'] as String?;
        final message = updateUserPassword?['message'] as String?;

        if (status == 'success') {
          final authService = ref.read(
            authServiceProvider,
          );

          // Log out
          await authService.logout(
            onSuccess: () {},
            onFailure: (
              String message,
            ) async {},
          );

          // Log in
          await authService.login(
            email: state.user.email,
            password: state.newPassword,
            onSuccess: (
              bool isTwoFactorAuthenticationRequired,
              String message,
            ) async {
              if (!isTwoFactorAuthenticationRequired) {
                state = state.copyWith(
                  user: state.user.copyWith(
                    // Password updated at might have a slight difference in api and locally here
                    passwordUpdatedAt: DateTime.now(),
                  ),
                  isChangingPassword: false,
                  currentPassword: '',
                  newPassword: '',
                );

                final localizations = ref.read(
                  appLocalizationsProvider,
                );
                await onSuccess(
                  isTwoFactorAuthenticationRequired,
                  localizations.passwordChangedSuccessfully,
                );
              }
              if (isTwoFactorAuthenticationRequired) {
                await onSuccess(
                  isTwoFactorAuthenticationRequired,
                  'Two factor authentication required',
                );
              }
            },
            onFailure: (
              String message,
              DialogTypeEnum dialogTypeEnum,
            ) async {
              state = state.copyWith(
                isChangingPassword: false,
              );

              ref.securityToDashboard();

              await onFailure(
                message,
                DialogTypeEnum.error,
              );
            },
          );
        }
        if (status != 'success') {
          state = state.copyWith(
            isChangingPassword: false,
          );

          await onFailure(
            message ?? 'Data error',
            DialogTypeEnum.error,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isChangingPassword: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> changePasswordLoginFor2FA({
    required String pinCodeForTwoFactorAuthentication,
    required Future<void> Function(
      String message,
    ) onSuccess,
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
      password: state.newPassword,
      pinCodeForTwoFactorAuthentication: pinCodeForTwoFactorAuthentication,
      onSuccess: (
        bool isTwoFactorAuthenticationRequired,
        String message,
      ) async {
        state = state.copyWith(
          user: state.user.copyWith(
            // Password updated at might have a slight difference in api and locally here
            passwordUpdatedAt: DateTime.now(),
          ),
          isChangingPassword: false,
          currentPassword: '',
          newPassword: '',
        );

        final localizations = ref.read(
          appLocalizationsProvider,
        );
        await onSuccess(
          localizations.passwordChangedSuccessfully,
        );
      },
      onFailure: (
        String message,
        DialogTypeEnum dialogTypeEnum,
      ) async {
        state = state.copyWith(
          isChangingPassword: false,
        );

        ref.securityToDashboard();

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> getConnectedDevices({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isDoingOperation;
    if (isDoingOperation) {
      return;
    }

    // ref.updateLastSeenStatus();

    state = state.copyWith(
      isLoadingConnectedDevices: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      path: AppUrls.authorized,
      document: GraphQLUsersQueries.user(
        allParameters: true,
        deviceIdField: true,
        deviceDeviceTypeField: true,
        deviceSessionTitleField: true,
        deviceAdditionalInfoField: true,
        deviceIsCurrentField: true,
      ),
      variables: {
        'id': state.user.id,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        // needs error handling, maybe a try catch or nullability checking
        final userResponse = result['user'];
        final connectedDevicesResponse = (userResponse['connectedDevices'] as List<dynamic>).cast<Map<String, dynamic>>();

        final connectedDevices = connectedDevicesResponse.map(
          (
            Map<String, dynamic> element,
          ) {
            return Device.fromJson(
              element,
            );
          },
        ).toList();

        state = state.copyWith(
          connectedDevices: connectedDevices,
          isLoadingConnectedDevices: false,
        );

        await onSuccess('');
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isLoadingConnectedDevices: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> changeTwoFactorAuthentication({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isDoingOperation;
    if (isDoingOperation) {
      return;
    }

    // ref.updateLastSeenStatus();

    state = state.copyWith(
      isChangingTwoFactorAuthentication: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.updateUser(
        mfaRequiredParameter: true,
      ),
      variables: {
        'id': state.user.id,
        'mfaRequired': !state.user.isTwoFactorAuthEnabled,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateUserResponse = result['updateUser'];
        final status = updateUserResponse?['status'] as String?;
        final message = updateUserResponse?['message'] as String?;

        if (status == 'success') {
          final updatedUser = state.user.copyWith(
            isTwoFactorAuthEnabled: !state.user.isTwoFactorAuthEnabled,
          );

          final authService = ref.read(
            authServiceProvider,
          );
          await authService.saveAuthUserData(
            authUserData: updatedUser,
          );

          state = state.copyWith(
            user: updatedUser,
            isChangingTwoFactorAuthentication: false,
          );

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          await onSuccess(
            state.user.isTwoFactorAuthEnabled
                ? localizations.twoFactorAuthenticationEnabledSuccessfully
                : localizations.twoFactorAuthenticationDisabledSuccessfully,
          );
        }
        if (status != 'success') {
          state = state.copyWith(
            isChangingTwoFactorAuthentication: false,
          );

          await onFailure(
            message ?? 'Data error',
            DialogTypeEnum.error,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isChangingTwoFactorAuthentication: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> deleteConnectedDevice({
    required int deviceId,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isDoingOperation;
    if (isDoingOperation) {
      return;
    }

    // ref.updateLastSeenStatus();

    state = state.copyWith(
      isLoadingConnectedDevices: true,
      connectedDeviceIdBeingDeleted: deviceId,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.deleteConnectedDevice(
        all: true,
      ),
      variables: {
        'id': deviceId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final deleteConnectedDevice = result['deleteConnectedDevice'];
        final status = deleteConnectedDevice?['status'] as String?;
        final message = deleteConnectedDevice?['message'] as String?;

        if (status == 'success') {
          state = state.copyWith(
            isLoadingConnectedDevices: false,
            connectedDeviceIdBeingDeleted: null,
            connectedDevices: [
              ...state.connectedDevices
                ..removeWhere(
                  (
                    Device device,
                  ) =>
                      device.id == deviceId,
                ),
            ],
          );

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          await onSuccess(
            localizations.deviceDisconnectedSuccessfully,
          );
        }
        if (status != 'success') {
          state = state.copyWith(
            isLoadingConnectedDevices: false,
            connectedDeviceIdBeingDeleted: null,
          );

          await onFailure(
            message ?? 'Data error',
            DialogTypeEnum.error,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isLoadingConnectedDevices: false,
          connectedDeviceIdBeingDeleted: null,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  // Future<void> deleteUser({
  //   required Future<void> Function(
  //     String message,
  //   ) onSuccess,
  //   required Future<void> Function(
  //     String message,
  //     DialogTypeEnum dialogTypeEnum,
  //   ) onFailure,
  // }) async {
  //   final isDoingOperation = state.isDoingOperation;
  //   if (isDoingOperation) {
  //     return;
  //   }
  //
  //   state = state.copyWith(
  //     isDeletingUser: true,
  //   );
  //
  //   final graphQLService = ref.read(
  //     graphQLServiceProvider,
  //   );
  //   await graphQLService.mutate(
  //     path: AppUrls.authorized,
  //     document: GraphQLUsersMutations.deleteUser(
  //       id: true,
  //     ),
  //     variables: {
  //       'id': state.user.id,
  //     },
  //     onSuccess: (
  //       Map<String, dynamic> result,
  //     ) async {
  //       final deleteUser = result['deleteUser'];
  //       final status = deleteUser?['status'] as String?;
  //       final message = deleteUser?['message'] as String?;
  //
  //       if (status == 'success') {
  //         state = state.copyWith(
  //           userBeforeUpdate: state.user,
  //           isDeletingUser: false,
  //         );
  //
  //         final localizations = ref.read(
  //           appLocalizationsProvider,
  //         );
  //
  //         await onSuccess(
  //           localizations.accountDeletedSuccessfully,
  //         );
  //
  //         final authService = ref.read(
  //           authServiceProvider,
  //         );
  //         authService.logout(
  //           onSuccess: () {},
  //           onFailure: (
  //             String message,
  //           ) async {
  //             await onFailure(
  //               message,
  //               DialogTypeEnum.error,
  //             );
  //           },
  //         );
  //       } else {
  //         state = state.copyWith(
  //           isDeletingUser: false,
  //         );
  //
  //         await onFailure(
  //           message ?? 'Data error',
  //           DialogTypeEnum.error,
  //         );
  //       }
  //       // to login
  //     },
  //     onFailure: (
  //       String message,
  //     ) async {
  //       state = state.copyWith(
  //         isDeletingUser: false,
  //       );
  //
  //       await onFailure(
  //         message,
  //         DialogTypeEnum.error,
  //       );
  //     },
  //   );
  // }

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

  void updateTwoFactorAuthenticationStep({
    required SecurityTwoFactorAuthenticationStepEnum twoFactorAuthStep,
  }) {
    if (twoFactorAuthStep == state.twoFactorAuthStep) {
      return;
    }

    state = state.copyWith(
      twoFactorAuthStep: twoFactorAuthStep,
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

  void updateConnectedDevices({
    required List<Device> connectedDevices,
  }) {
    if (connectedDevices == state.connectedDevices) {
      return;
    }

    state = state.copyWith(
      connectedDevices: connectedDevices,
    );
  }

  void updateCurrentPassword({
    required String currentPassword,
  }) {
    if (currentPassword == state.currentPassword) {
      return;
    }

    state = state.copyWith(
      currentPassword: currentPassword,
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

  void isFullScreenEnabledCurrentPasswordVisibility() {
    state = state.copyWith(
      isCurrentPasswordShown: !state.isCurrentPasswordShown,
    );
  }

  void isFullScreenEnabledNewPasswordVisibility() {
    state = state.copyWith(
      isNewPasswordShown: !state.isNewPasswordShown,
    );
  }

// void updatePinCode({
//   required String pinCode,
// }) {
//   if (pinCode == state.pinCode) {
//     return;
//   }
//
//   state = state.copyWith(
//     pinCode: pinCode,
//   );
// }

  ///endregion Events
}
