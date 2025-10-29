import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/network/api_caller_provider.dart';
import '../../../core/network/graph_ql_service_provider.dart';
import '../../../core/values/constants/app_urls.dart';
import '../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../auth/domain/entities/auth_user_data.dart';
import '../core/values/enums/settings_email_step_enum.dart';
import '../core/values/enums/settings_save_type_enum.dart';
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

  Future<void> afterViewReady() async {
    await Future.delayed(
      Duration(
        seconds: 3,
      ),
    );

    final defaultUser = AuthUserData.defaultObject().copyWith(
      id: 54,
      personalTitle: AuthPersonalTitleEnum.mister,
      firstName: 'initialFirstName',
      lastName: 'initialLastName',
      username: 'initialUsername',
      residenceLocation: 'initialResidenceLocation',
      email: 'muhammadazezy98@gmail.com',
      dateOfBirth: DateTime(1990, 1, 1),
      bio: 'thisIsMyBioThatCantHaveSpacesVeryNice',
    );

    state = state.copyWith(
      user: defaultUser.copyWith(),
      userBeforeUpdate: defaultUser.copyWith(),
      isLoading: false,
    );
  }

  Future<void> updateUserSettings({
    required SettingsTypeEnum settingsType,
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    if (state.isSavingUserAccountInformation || state.isSavingUserEmail || state.isSavingUserResidenceLocation) {
      return;
    }

    state = state.copyWith(
      isSavingUserAccountInformation: settingsType == SettingsTypeEnum.accountInformation,
      isSavingUserEmail: settingsType == SettingsTypeEnum.email,
      isSavingUserResidenceLocation: settingsType == SettingsTypeEnum.residenceLocation,
      isDeletingUser: false,
    );

    // await Future.delayed(
    //   Duration(
    //     seconds: 3,
    //   ),
    // );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.mutate(
      path: AppUrls.authorized,
      document: '''
      mutation updateUserSettings(
        \$id: Int!,
        \$username: String!,
        \$personalTitle: String!,
        \$firstName: String!,
        \$lastName: String!,
        \$dateOfBirth: String!,
        \$bio: String!
      ) {
        updateUser(
          id: \$id,
          username: \$username,
          personalTitle: \$personalTitle,
          firstName: \$firstName,
          lastName: \$lastName,
          dateOfBirth: \$dateOfBirth,
          bio: \$bio
        ) {
          status
          message
        }
      }
    ''',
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
        state = state.copyWith(
          isSavingUserAccountInformation: false,
          isSavingUserEmail: false,
          isSavingUserResidenceLocation: false,
          isDeletingUser: false,
        );

        final updateUser = result['updateUser'];
        final status = updateUser?['status'] as String?;
        final message = updateUser?['message'] as String?;

        if (status == 'success') {
          await onSuccess();
        } else {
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
          isSavingUserAccountInformation: false,
          isSavingUserEmail: false,
          isSavingUserResidenceLocation: false,
          isDeletingUser: false,
        );

        await onFailure(
          message,
          DialogTypeEnum.error,
        );
      },
    );

    // final apiCaller = ref.read(
    //   apiCallerProvider,
    // );
    //
    // await apiCaller.postFormData(
    //   url: AppUrls.register,
    //   token: '',
    //   data: FormData.fromMap(
    //     {
    //       'email': state.email,
    //       'password': state.password,
    //       'pinCode': state.pincode,
    //       'personalTitle': state.personalTitle.key,
    //       'firstName': state.firstName,
    //       'lastName': state.lastName,
    //       'dateOfBirth': formattedDateOfBirth,
    //       'username': state.username,
    //       'bio': state.bio,
    //       'address': state.residenceLocation,
    //     },
    //   ),
    //   onSuccess: (
    //     dynamic data,
    //   ) async {
    //     state = state.copyWith(
    //       isSavingUser: false,
    //     );
    //
    //   },
    //   onError: (
    //     String? key,
    //     String message,
    //   ) async {
    //     state = state.copyWith(
    //       isRegistering: false,
    //     );
    //
    //     await onFailure(
    //       message,
    //       DialogTypeEnum.error,
    //     );
    //   },
    // );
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