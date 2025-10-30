import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_users_mutations.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/network/api_caller_provider.dart';
import '../../../core/values/constants/app_urls.dart';
import '../../auth/domain/entities/auth_user_data.dart';
import '../core/values/enums/settings_email_step_enum.dart';
import 'ui/settings_ui_state.dart';

class SettingsController extends AutoDisposeNotifier<SettingsUiState> {
  @override
  SettingsUiState build() {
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

  SettingsUiState _onInit() => SettingsUiState.defaultObj();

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
      isLoading: false,
    );
  }

  Future<void> editAccountInformation({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isEditingAccountInformation ||
        state.isEditingEmail ||
        state.isEditingResidenceLocation ||
        state.isEditingOnlineStatusVisibility ||
        state.isDeletingUser;

    if (isDoingOperation) {
      return;
    }

    state = state.copyWith(
      isEditingAccountInformation: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.mutate(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.updateUser(
        all: true,
        address: false,
        isOnline: false,
      ),
      variables: {
        'id': state.user.id,
        'username': state.user.username,
        'personalTitle': state.user.personalTitle.key,
        'firstName': state.user.firstName,
        'lastName': state.user.lastName,
        'dateOfBirth': state.user.formattedDateOfBirth,
        'bio': state.user.bio,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateUser = result['updateUser'];
        final status = updateUser?['status'] as String?;
        final message = updateUser?['message'] as String?;

        if (status == 'success') {
          state = state.copyWith(
            userBeforeUpdate: state.user,
            isEditingAccountInformation: false,
          );

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          await onSuccess(
            localizations.accountInformationEdittedSuccessfully,
          );
        } else {
          state = state.copyWith(
            isEditingAccountInformation: false,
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
          isEditingAccountInformation: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> editEmail({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isEditingAccountInformation ||
        state.isEditingEmail ||
        state.isEditingResidenceLocation ||
        state.isEditingOnlineStatusVisibility ||
        state.isDeletingUser;

    if (isDoingOperation) {
      return;
    }

    state = state.copyWith(
      isEditingEmail: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.mutate(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.updateUserEmail(
        all: true,
      ),
      variables: {
        'id': state.user.id,
        'email': state.userBeforeUpdate.email,
        'newEmail': state.user.email,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateUserEmail = result['updateUserEmail'];
        final status = updateUserEmail?['status'] as String?;
        final message = updateUserEmail?['message'] as String?;

        if (status == 'success') {
          state = state.copyWith(
            userBeforeUpdate: state.user,
            isEditingEmail: false,
          );

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          await onSuccess(
            localizations.emailEdittedSuccessfully,
          );
        } else {
          state = state.copyWith(
            isEditingEmail: false,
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
          isEditingEmail: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> editResidenceLocation({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isEditingAccountInformation ||
        state.isEditingEmail ||
        state.isEditingResidenceLocation ||
        state.isEditingOnlineStatusVisibility ||
        state.isDeletingUser;

    if (isDoingOperation) {
      return;
    }

    state = state.copyWith(
      isEditingResidenceLocation: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.mutate(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.updateUser(
        id: true,
        address: true,
      ),
      variables: {
        'id': state.user.id,
        'address': state.user.residenceLocation,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateUser = result['updateUser'];
        final status = updateUser?['status'] as String?;
        final message = updateUser?['message'] as String?;

        if (status == 'success') {
          state = state.copyWith(
            userBeforeUpdate: state.user,
            isEditingResidenceLocation: false,
          );

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          await onSuccess(
            localizations.residenceLocationEdittedSuccessfully,
          );
        } else {
          state = state.copyWith(
            isEditingResidenceLocation: false,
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
          isEditingResidenceLocation: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> editOnlineStatusVisibility({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isEditingAccountInformation ||
        state.isEditingEmail ||
        state.isEditingResidenceLocation ||
        state.isEditingOnlineStatusVisibility ||
        state.isDeletingUser;

    if (isDoingOperation) {
      return;
    }

    state = state.copyWith(
      isEditingOnlineStatusVisibility: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.mutate(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.updateUser(
        id: true,
        isOnline: true,
      ),
      variables: {
        'id': state.user.id,
        'isOnline': state.user.isOnlineVisible,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateUser = result['updateUser'];
        final status = updateUser?['status'] as String?;
        final message = updateUser?['message'] as String?;

        if (status == 'success') {
          state = state.copyWith(
            userBeforeUpdate: state.user,
            isEditingOnlineStatusVisibility: false,
          );

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          await onSuccess(
            localizations.onlineStatusVisibilityEdittedSuccessfully,
          );
        } else {
          state = state.copyWith(
            isEditingOnlineStatusVisibility: false,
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
          isEditingOnlineStatusVisibility: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> deleteUser({
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final isDoingOperation = state.isEditingAccountInformation ||
        state.isEditingEmail ||
        state.isEditingResidenceLocation ||
        state.isEditingOnlineStatusVisibility ||
        state.isDeletingUser;

    if (isDoingOperation) {
      return;
    }

    state = state.copyWith(
      isDeletingUser: true,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.mutate(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.deleteUser(
        id: true,
      ),
      variables: {
        'id': state.user.id,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final deleteUser = result['deleteUser'];
        final status = deleteUser?['status'] as String?;
        final message = deleteUser?['message'] as String?;

        if (status == 'success') {
          // Change logic here (going to log in and showing success message)
          state = state.copyWith(
            userBeforeUpdate: state.user,
            isDeletingUser: false,
          );

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          await onSuccess(
            localizations.onlineStatusVisibilityEdittedSuccessfully,
          );
        } else {
          state = state.copyWith(
            isDeletingUser: false,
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
          isDeletingUser: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void update({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function(
      String message,
    ) onSuccess,
  }) async {
    // final updateUseCase = ref.read(
    //   authInfoUpdateUseCaseProvider,
    // );
    //
    // final localizations = ref.read(
    //   appLocalizationsProvider,
    // );
    //
    // var validationMessage = '';
    //
    // // if (state.user?.username.isEmpty == true) {
    // //   validationMessage += '${localizations.nameRequired} \n';
    // // }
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
    // state = state.copyWith(
    //   isLoading: true,
    // );
    //
    // final result = await updateUseCase.call(
    //   update_name.Params(
    //     // username: state.user?.username ?? '',
    //     username: '',
    //     twoFactorEnabled: false,
    //   ),
    // );
    //
    // result.fold(
    //   (Failure failure) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //     );
    //
    //     await onFailure(
    //       failure.message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    //   (DataState<AuthInfoData> dataState) async {
    //     final authInfoUserData = dataState.data.user;
    //     final authInfoTokenData = dataState.data.tokens;
    //
    //     final updatedUserData = state.user.copyWith(
    //         // id: authInfoUserData.id,
    //         // username: authInfoUserData.username,
    //         // email: authInfoUserData.email,
    //         // phoneNumber: authInfoUserData.phoneNumber,
    //         // countryCode: authInfoUserData.countryCode,
    //         );
    //
    //     final authService = ref.read(
    //       authServiceProvider,
    //     );
    //     authService.saveAuthUserData(
    //       authUserData: updatedUserData,
    //     );
    //     authService.saveTokens(
    //       tokens: AuthTokensData(
    //         token: authInfoTokenData.token,
    //         refreshToken: authInfoTokenData.refreshToken,
    //       ),
    //     );
    //
    //     state = state.copyWith(
    //       isLoading: false,
    //       user: updatedUserData,
    //       isEditingMode: false,
    //     );
    //
    //     onSuccess(
    //       localizations.operationIsDone,
    //     );
    //   },
    // );
  }

  Future<bool> getUser({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    bool gotUser = false;

    state = state.copyWith(
      isLoading: false,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.get(
      url: AppUrls.user,
      token: '',
      onSuccess: (
        dynamic data,
      ) async {
        state = state.copyWith(
          isLoading: false,
        );

        gotUser = true;
      },
      onError: (
        String? key,
        String message,
      ) async {
        state = state.copyWith(
          isLoading: false,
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

    return gotUser;
  }

  Future<void> getAuthInfoProfile({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    // final useCase = ref.read(
    //   authInfoProfileUseCaseProvider,
    // );
    //
    // state = state.copyWith(
    //   isLoading: true,
    // );
    //
    // final localization = ref.read(
    //   appLocalizationsProvider,
    // );
    //
    // ref.showLoading(
    //   title: localization.pleaseWait,
    //   description: localization.loading,
    // );
    //
    // final result = await useCase.call(
    //   NoParams(),
    // );
    //
    // final service = ref.read(
    //   authServiceProvider,
    // );
    //
    // final localUserData = await service.getAuthUserData();
    //
    // result.fold(
    //   (Failure failure) async {
    //     state = state.copyWith(
    //       isLoading: false,
    //       user: localUserData,
    //     );
    //
    //     ref.hideLoading();
    //
    //     await onFailure(
    //       failure.message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    //   (DataState<AuthInfoProfileData> dataState) async {
    //     final authInfoUserData = dataState.data;
    //
    //     final updatedLocalUserData = localUserData?.copyWith(
    //         // id: authInfoUserData.user.id,
    //         // username: authInfoUserData.user.username,
    //         // email: authInfoUserData.user.email,
    //         // phoneNumber: authInfoUserData.user.phoneNumber,
    //         // countryCode: authInfoUserData.countryCode,
    //         );
    //
    //     if (updatedLocalUserData != null) {
    //       service.saveAuthUserData(
    //         authUserData: updatedLocalUserData,
    //       );
    //     }
    //
    //     state = state.copyWith(
    //       isLoading: false,
    //       user: updatedLocalUserData,
    //     );
    //
    //     ref.hideLoading();
    //   },
    // );
  }

  void deleteImage() {
    // state = state.copyWith(
    //   user: state.user.copyWith(),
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

  void updateEmailEditStep({
    required SettingsEmailStepEnum emailEditStep,
  }) {
    if (emailEditStep == state.emailEditStep) {
      return;
    }

    state = state.copyWith(
      emailEditStep: emailEditStep,
    );
  }

  void toggleEditingMode() {
    state = state.copyWith(
      isEditingMode: !state.isEditingMode,
    );
  }

  Future<void> upload({
    required List<XFile> files,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function(
      Media media,
    ) onSuccess,
  }) async {
    // if (files.length != 1) {
    //   return;
    // }
    //
    // final service = ref.read(
    //   mediasServiceProvider,
    // );
    //
    // state = state.copyWith(
    //   isUploading: true,
    // );
    //
    // final result = await service.upload(
    //   file: files.first,
    //   onSuccess: (
    //     Media media,
    //   ) async {
    //     state = state.copyWith(
    //       user: state.user.copyWith(),
    //       isUploading: false,
    //     );
    //
    //     onSuccess(
    //       media,
    //     );
    //   },
    //   onError: (
    //     String? key,
    //     String errorMessage,
    //   ) {
    //     state = state.copyWith(
    //       isUploading: false,
    //     );
    //
    //     onFailure(
    //       errorMessage,
    //       DialogTypeEnum.error,
    //     );
    //   },
    //   onSendProgress: (
    //     int sent,
    //     int total,
    //   ) {
    //     state = state.copyWith(
    //       sentFromUploadingImage: sent,
    //       totalFromUploadingImage: total,
    //     );
    //   },
    //   cancelToken: CancelToken(),
    //   isProtected: false,
    //   isEncrypted: false,
    //   isPublic: false,
    // );
  }

  ///endregion Events
}