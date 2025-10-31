import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth/domain/entities/auth_user_data.dart';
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
    final authService = ref.read(
      authServiceProvider,
    );

    final user = await authService.getAuthUserData();

    state = state.copyWith(
      user: user!.copyWith(),
      userBeforeUpdate: user.copyWith(),
      isLoadingUser: false,
    );
  }

  // Future<void> editSettings({
  //   required SettingsTypeEnum settingsType,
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
  //     isEditingAccountInformation: settingsType == SettingsTypeEnum.accountInformation,
  //     isEditingEmail: settingsType == SettingsTypeEnum.email,
  //     isEditingResidenceLocation: settingsType == SettingsTypeEnum.residenceLocation,
  //     isEditingOnlineStatusVisibility: settingsType == SettingsTypeEnum.onlineStatusVisibility,
  //   );
  //
  //   final mutationDocument = switch (settingsType) {
  //     SettingsTypeEnum.accountInformation => GraphQLUsersMutations.updateUser(
  //         all: true,
  //         address: false,
  //         isOnline: false,
  //       ),
  //     SettingsTypeEnum.email => GraphQLUsersMutations.updateUserEmail(
  //         all: true,
  //       ),
  //     SettingsTypeEnum.residenceLocation => GraphQLUsersMutations.updateUser(
  //         id: true,
  //         address: true,
  //       ),
  //     SettingsTypeEnum.onlineStatusVisibility => GraphQLUsersMutations.updateUser(
  //         id: true,
  //         isOnline: true,
  //       ),
  //   };
  //   final mutationVariables = switch (settingsType) {
  //     SettingsTypeEnum.accountInformation => {
  //         'id': state.user.id,
  //         'username': state.user.username,
  //         'personalTitle': state.user.personalTitle.key,
  //         'firstName': state.user.firstName,
  //         'lastName': state.user.lastName,
  //         'dateOfBirth': state.user.formattedDateOfBirth,
  //         'bio': state.user.bio,
  //       },
  //     SettingsTypeEnum.email => {
  //         'id': state.user.id,
  //         'email': state.userBeforeUpdate.email,
  //         'newEmail': state.user.email,
  //       },
  //     SettingsTypeEnum.residenceLocation => {
  //         'id': state.user.id,
  //         'address': state.user.residenceLocation,
  //       },
  //     SettingsTypeEnum.onlineStatusVisibility => {
  //         'id': state.user.id,
  //         'isOnline': state.user.isOnlineVisible,
  //       },
  //   };
  //
  //   final graphQLService = ref.read(
  //     graphQLServiceProvider,
  //   );
  //   await graphQLService.mutate(
  //     path: AppUrls.authorized,
  //     document: mutationDocument,
  //     variables: mutationVariables,
  //     onSuccess: (
  //       Map<String, dynamic> result,
  //     ) async {
  //       final update = switch (settingsType) {
  //         SettingsTypeEnum.accountInformation => result['updateUser'],
  //         SettingsTypeEnum.email => result['updateUserEmail'],
  //         SettingsTypeEnum.residenceLocation => result['updateUser'],
  //         SettingsTypeEnum.onlineStatusVisibility => result['updateUser'],
  //       };
  //
  //       final status = update?['status'] as String?;
  //       final message = update?['message'] as String?;
  //
  //       if (status == 'success') {
  //         state = state.copyWith(
  //           userBeforeUpdate: state.user,
  //           isEditingAccountInformation: false,
  //           isEditingEmail: false,
  //           isEditingResidenceLocation: false,
  //           isEditingOnlineStatusVisibility: false,
  //         );
  //
  //         final localizations = ref.read(
  //           appLocalizationsProvider,
  //         );
  //         final successMessage = switch (settingsType) {
  //           SettingsTypeEnum.accountInformation => localizations.accountInformationEdittedSuccessfully,
  //           SettingsTypeEnum.email => localizations.emailEdittedSuccessfully,
  //           SettingsTypeEnum.residenceLocation => localizations.residenceLocationEdittedSuccessfully,
  //           SettingsTypeEnum.onlineStatusVisibility => localizations.onlineStatusVisibilityEdittedSuccessfully,
  //         };
  //
  //         await onSuccess(
  //           successMessage,
  //         );
  //       } else {
  //         state = state.copyWith(
  //           isEditingAccountInformation: false,
  //         );
  //
  //         await onFailure(
  //           message ?? 'Data error',
  //           DialogTypeEnum.error,
  //         );
  //       }
  //     },
  //     onFailure: (
  //       String message,
  //     ) async {
  //       state = state.copyWith(
  //         isEditingAccountInformation: false,
  //         isEditingEmail: false,
  //         isEditingResidenceLocation: false,
  //         isEditingOnlineStatusVisibility: false,
  //       );
  //
  //       await onFailure(
  //         message,
  //         DialogTypeEnum.error,
  //       );
  //     },
  //   );
  // }
  //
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