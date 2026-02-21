import 'dart:convert';

import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/auth_info/domain/entities/auth_info_profile_data.dart';
import 'package:ads_mah_mobile/app/features/auth_info/providers/auth_info_profile_use_case_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/users/graph_ql_users_mutations.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/values/constants/app_urls.dart';
import '../../ads/core/values/constants/ads_constants.dart';
import '../../auth/domain/entities/auth_tokens_data.dart';
import '../../auth/domain/entities/auth_user_data.dart';
import '../../auth_info/domain/entities/auth_info_data.dart';
import '../../auth_info/domain/use_cases/auth_info_update_use_case.dart' as update_name;
import '../../auth_info/providers/auth_info_update_use_case_provider.dart';
import '../../profile/presentation/ui/profile_ui_state.dart';
import '../../generic/location_selector/domain/entities/location_models.dart';

class ProfileController extends AutoDisposeNotifier<ProfileUiState> {
  @override
  ProfileUiState build() {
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

  ProfileUiState _onInit() => ProfileUiState.defaultObj();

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

    await getAuthUserData(
      onSuccess: onSuccess,
      onFailure: onFailure,
    );
  }

  Future<void> logout({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    if (state.isLoggingOut) {
      return;
    }

    state = state.copyWith(
      isLoggingOut: true,
    );

    ref.router.pop();

    ref.showLoading();

    final authService = ref.read(
      authServiceProvider,
    );
    await authService.logout(
      onSuccess: () async {
        ref.router.replaceNamed(
          AppRouterEnum.dashboard.name,
        );

        await onSuccess(
          '',
        );
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isLoggingOut: false,
        );

        await onFailure(
          '',
          DialogTypeEnum.error,
        );
      },
    );

    ref.hideLoading();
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
    final updateUseCase = ref.read(
      authInfoUpdateUseCaseProvider,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    var validationMessage = '';

    // if (state.user?.username.isEmpty == true) {
    //   validationMessage += '${localizations.nameRequired} \n';
    // }

    if (validationMessage.isNotEmpty) {
      await onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    state = state.copyWith(
      isLoading: true,
    );

    final result = await updateUseCase.call(
      update_name.Params(
        // username: state.user?.username ?? '',
        username: '',
        twoFactorEnabled: false,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<AuthInfoData> dataState) async {
        final authInfoTokenData = dataState.data.tokens;

        final updatedUserData = state.user?.copyWith();

        if (updatedUserData != null) {
          final authService = ref.read(
            authServiceProvider,
          );
          authService.saveAuthUserData(
            authUserData: updatedUserData,
          );
          authService.saveTokens(
            tokens: AuthTokensData(
              token: authInfoTokenData.token,
              refreshToken: authInfoTokenData.refreshToken,
            ),
          );
        }

        state = state.copyWith(
          isLoading: false,
          user: updatedUserData,
          isEditingMode: false,
        );

        onSuccess(
          localizations.operationIsDone,
        );
      },
    );
  }

  void updateLocation({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required void Function(
      String message,
    ) onSuccess,
  }) async {
    final updateUseCase = ref.read(
      authInfoUpdateUseCaseProvider,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final locationSelection = state.locationSelection;

    if (locationSelection == null) {
      await onFailure(
        localizations.invalidResidenceLocation,
        DialogTypeEnum.warning,
      );
      return;
    }

    state = state.copyWith(
      isLoading: true,
    );

    final result = await updateUseCase.call(
      update_name.Params(
        username: '',
        twoFactorEnabled: false,
        governorateId: locationSelection.governorate?.id,
        cityId: locationSelection.city?.id,
        areaId: locationSelection.area?.id,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<AuthInfoData> dataState) async {
        final authInfoTokenData = dataState.data.tokens;

        final updatedUserData = state.user?.copyWith(
          residenceLocation: locationSelection.fullAddress,
        );

        if (updatedUserData != null) {
          final authService = ref.read(
            authServiceProvider,
          );
          authService.saveAuthUserData(
            authUserData: updatedUserData,
          );
          authService.saveTokens(
            tokens: AuthTokensData(
              token: authInfoTokenData.token,
              refreshToken: authInfoTokenData.refreshToken,
            ),
          );
        }

        state = state.copyWith(
          isLoading: false,
          user: updatedUserData,
          // We might want a separate editing mode for location, but for now we can just turn off general editing mode or do nothing
        );

        onSuccess(
          localizations.operationIsDone,
        );
      },
    );
  }

  Future<void> getAuthInfoProfile({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final useCase = ref.read(
      authInfoProfileUseCaseProvider,
    );

    state = state.copyWith(
      isLoading: true,
    );

    final localization = ref.read(
      appLocalizationsProvider,
    );

    ref.showLoading(
      title: localization.pleaseWait,
      description: localization.loading,
    );

    final result = await useCase.call(
      NoParams(),
    );

    final service = ref.read(
      authServiceProvider,
    );

    final localUserData = await service.user;

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
          user: localUserData,
        );

        ref.hideLoading();

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<AuthInfoProfileData> dataState) async {
        final authInfoUserData = dataState.data;

        final updatedLocalUserData = localUserData?.copyWith(
            // id: authInfoUserData.user.id,
            // username: authInfoUserData.user.username,
            // email: authInfoUserData.user.email,
            // phoneNumber: authInfoUserData.user.phoneNumber,
            // countryCode: authInfoUserData.countryCode,
            );

        if (updatedLocalUserData != null) {
          service.saveAuthUserData(
            authUserData: updatedLocalUserData,
          );
        }

        state = state.copyWith(
          isLoading: false,
          user: updatedLocalUserData,
        );

        ref.hideLoading();
      },
    );
  }

  Future<void> getAuthUserData({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    required Future<void> Function(
      String message,
    ) onSuccess,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    final localization = ref.read(
      appLocalizationsProvider,
    );

    // ref.showLoading(
    //   title: localization.pleaseWait,
    //   description: localization.loading,
    // );

    final authService = ref.read(
      authServiceProvider,
    );

    final user = await authService.user;

    if (user == null) {
      state = state.copyWith(
        isLoading: false,
      );

      // ref.hideLoading();

      await onFailure(
        'Error fetching user',
        DialogTypeEnum.error,
      );

      return;
    }

    state = state.copyWith(
      isLoading: false,
      user: user,
    );

    // ref.hideLoading();
  }

  // void deleteImage() {
  //   state = state.copyWith(
  //     user: state.user?.copyWith(),
  //     isSubmitButtonEnabled: true,
  //   );
  // }

  Future<void> updateUser({
    required AuthUserData? user,
  }) async {
    if (user == state.user) {
      return;
    }

    final service = ref.read(
      authServiceProvider,
    );

    state = state.copyWith(
      user: user,
      isSubmitButtonEnabled: user != await service.user,
    );
  }

  void updateLocationSelection({
    required LocationSelection selection,
  }) {
    state = state.copyWith(
      locationSelection: selection,
      user: state.user?.copyWith(
        residenceLocation: selection.fullAddress,
      ),
      isSubmitButtonEnabled: true,
    );
  }

  void toggleEditingMode() {
    state = state.copyWith(
      isEditingMode: !state.isEditingMode,
    );
  }

  // Future<void> upload({
  //   required List<XFile> files,
  //   required Future<void> Function(
  //     String message,
  //     DialogTypeEnum dialogTypeEnum,
  //   ) onFailure,
  //   required void Function(
  //     Media media,
  //   ) onSuccess,
  // }) async {
  //   if (files.length != 1) {
  //     return;
  //   }
  //
  //   final service = ref.read(
  //     mediasServiceProvider,
  //   );
  //
  //   state = state.copyWith(
  //     isUploading: true,
  //   );
  //
  //   final result = await service.upload(
  //     file: files.first,
  //     onSuccess: (
  //       Media media,
  //     ) async {
  //       state = state.copyWith(
  //         user: state.user?.copyWith(),
  //         isUploading: false,
  //         isSubmitButtonEnabled: true,
  //       );
  //
  //       onSuccess(
  //         media,
  //       );
  //     },
  //     onError: (
  //       String? key,
  //       String errorMessage,
  //     ) {
  //       state = state.copyWith(
  //         isUploading: false,
  //       );
  //
  //       onFailure(
  //         errorMessage,
  //         DialogTypeEnum.error,
  //       );
  //     },
  //     onSendProgress: (
  //       int sent,
  //       int total,
  //     ) {
  //       state = state.copyWith(
  //         sentFromUploadingImage: sent,
  //         totalFromUploadingImage: total,
  //       );
  //     },
  //     cancelToken: CancelToken(),
  //     isProtected: false,
  //     isEncrypted: false,
  //     isPublic: false,
  //   );
  // }

  Future<void> updateProfilePicture({
    required BuildContext context,
    required XFile xFile,
  }) async {
    if (state.isEditing) {
      return;
    }

    state = state.copyWith(
      isUploading: true,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final webp = await AppImageVideoUtils.xFileToWebpXFileWithCompress(
      originalFile: xFile,
      maxWidth: AdsConstants.webpMaxImageWidth,
      maxHeight: AdsConstants.webpMaxImageHeight,
    );

    if (webp == null) {
      state = state.copyWith(
        isUploading: false,
      );

      await context.showAlertDialog<void>(
          message: localizations.someErrorHappened,
          dialogTypeEnum: DialogTypeEnum.error,
          onOk: () {
            context.pop();
          });

      return;
    }

    final imageSize = await webp?.length();

    if (imageSize != null) {
      if (imageSize > (AdsConstants.maxImageSizeMegaBytes * 1024 * 1024)) {
        state = state.copyWith(
          isUploading: false,
        );

        await context.showAlertDialog<void>(
            message:
                '${localizations.youUploadedAnImageThatIsAboveTheMaxSizeConstraintWhichIs} ${AdsConstants.maxImageSizeMegaBytes} ${localizations.megaBytes}',
            dialogTypeEnum: DialogTypeEnum.error,
            onOk: () {
              context.pop();
            });

        return;
      }
    }

    final multipartFile = await AppImageVideoUtils.xFileToMultipartFile(
      xFile: webp!,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final token = await authService.token;

    await apiCaller.postFormData(
      url: AppUrls.authorized,
      token: token,
      data: FormData.fromMap(
        {
          'operations': jsonEncode(
            {
              'query': GraphQLUsersMutations.updateProfilePic(
                userId: state.user?.id ?? -1,
              ),
              'variables': {
                'file': {}, // {} or null
              },
            },
          ),
          'operationName': 'updateProfilePic',
          'map': jsonEncode(
            {
              'file': [
                'variables.file',
              ],
            },
          ),
          'file': multipartFile,
        },
      ),
      onSuccess: (
        dynamic result,
      ) async {
        final data = result['data'] as Map<String, dynamic>?;
        final updateProfilePic = data?['updateProfilePic'] as Map<String, dynamic>?;
        final status = updateProfilePic?['status'] as String?;
        final message = updateProfilePic?['message'] as String?;

        if (status == 'success') {
          final user = await authService.userFromApiOnly;

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          context.pop();

          context.showToast(
            localizations.profilePictureUpdatedSuccessfully,
          );

          state = state.copyWith(
            isUploading: false,
            user: user,
          );
        } else {
          state = state.copyWith(
            isUploading: false,
          );

          await context.showAlertDialog<void>(
              message: message ?? 'Data error',
              dialogTypeEnum: DialogTypeEnum.error,
              onOk: () {
                context.pop();
              });
        }
      },
      onError: (
        String? key,
        String message,
      ) async {
        state = state.copyWith(
          isUploading: false,
        );

        await context.showAlertDialog<void>(
            message: message,
            dialogTypeEnum: DialogTypeEnum.error,
            onOk: () {
              context.pop();
            });
      },
    );
  }

  Future<void> deleteProfilePicture({
    required BuildContext context,
  }) async {
    if (state.isEditing) {
      return;
    }

    state = state.copyWith(
      isDeleting: true,
    );

    final authService = ref.read(
      authServiceProvider,
    );

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLUsersMutations.deleteProfilePic(),
      variables: {
        'id': state.user?.id ?? -1,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final deleteProfilePicResponse = result['deleteProfilePic'] as Map<String, dynamic>?;
        final status = deleteProfilePicResponse?['status'] as String?;
        final message = deleteProfilePicResponse?['message'] as String?;

        if (status == 'success') {
          final user = await authService.userFromApiOnly;

          final localizations = ref.read(
            appLocalizationsProvider,
          );

          context.pop();

          context.showToast(
            localizations.profilePictureRemovedSuccessfully,
          );

          state = state.copyWith(
            isDeleting: false,
            user: user,
          );
        } else {
          state = state.copyWith(
            isDeleting: false,
          );

          await context.showAlertDialog<void>(
              message: message ?? 'Data error',
              dialogTypeEnum: DialogTypeEnum.error,
              onOk: () {
                context.pop();
              });
        }
      },
      onFailure: (
        String message,
      ) async {
        state = state.copyWith(
          isDeleting: false,
        );

        await context.showAlertDialog<void>(
            message: message,
            dialogTypeEnum: DialogTypeEnum.error,
            onOk: () {
              context.pop();
            });
      },
    );
  }

  ///endregion Events
}
