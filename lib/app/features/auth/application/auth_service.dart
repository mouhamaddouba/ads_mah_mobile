import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/utils/app_hive_utils.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/values/constants/app_hive_constants.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller_provider.dart';
import 'package:ads_mah_mobile/app/core/notifications/fcm/fcm_topics_utils.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/utils/app_device_info_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_user_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/constants/app_urls.dart';
import '../../users/providers/users_info_service_provider.dart';
import '../domain/entities/auth_data.dart';
import '../domain/entities/auth_tokens_data.dart';
import '../domain/entities/auth_user_data.dart';

class AuthService {
  final Ref ref;

  late final AppStorage appStorage;

  AuthService({
    required this.ref,
  }) : appStorage = ref.read(
          appStorageProvider,
        );

  Future<void> saveAuthUserData({
    required AuthUserData authUserData,
  }) async {
    await saveIsLoggedIn(
      value: true,
    );

    // await saveIsGuest(
    //   value: false,
    // );

    ref.invalidate(
      authUserProvider,
    );

    return appStorage.writeSecure(
      key: AppStorageKeys.authUserData,
      value: authUserData.toJson(),
    );
  }

  Future<void> saveTokens({
    required AuthTokensData tokens,
  }) async {
    await saveToken(
      token: tokens.token,
    );

    await saveRefreshToken(
      refreshToken: tokens.refreshToken,
    );
  }

  Future<void> saveToken({
    required String token,
  }) async {
    await appStorage.writeSecure(
      key: AppStorageKeys.token,
      value: token,
    );
  }

  Future<void> saveRefreshToken({
    required String refreshToken,
  }) async {
    await appStorage.writeSecure(
      key: AppStorageKeys.refreshToken,
      value: refreshToken,
    );
  }

  Future<void> saveIsLoggedIn({
    required bool value,
  }) async {
    return await appStorage.write(
      key: AppStorageKeys.isLoggedIn,
      value: value,
    );
  }

  // Future<void> saveIsGuest({
  //   required bool value,
  // }) async {
  //   return await appStorage.write(
  //     key: AppStorageKeys.isGuest,
  //     value: value,
  //   );
  // }

  Future<void> updateUser({
    required String username,
    required Media? image,
  }) async {
    var currentAuthUserData = await _authData;
    currentAuthUserData = currentAuthUserData?.copyWith(
        // username: username,
        );

    return appStorage.writeSecure(
      key: AppStorageKeys.authUserData,
      value: currentAuthUserData?.toJson(),
    );
  }

  Future<AuthUserData?> get _authData async {
    final encodedData = await appStorage.readSecure<Map<String, dynamic>?>(
      key: AppStorageKeys.authUserData,
      defaultValue: null,
    );

    if (encodedData != null) {
      return AuthUserData.fromJson(
        encodedData,
      );
    }

    final user = await _getUserFromApi();
    if (user != null) {
      await saveAuthUserData(
        authUserData: user,
      );
    }

    return user;
  }

  Future<AuthUserData?> get user async => await _authData;

  Future<AuthUserData?> get userFromApiOnly async {
    final userFromApi = await _getUserFromApi();

    if (userFromApi == null) {
      return null;
    }

    await saveAuthUserData(
      authUserData: userFromApi,
    );

    return userFromApi;
  }

  // Future<String> get id async => (await user)?.id ?? '';
  Future<String> get id async => '';

  // Future<String> get username async => (await user)?.username ?? '';
  Future<String> get username async => '';

  // Future<String> get email async => (await user)?.email ?? '';
  Future<String> get email async => '';

  // Future<String> get phoneNumber async => (await user)?.phoneNumber ?? '';
  Future<String> get phoneNumber async => '';

  Future<String> get token async => appStorage.readSecure(
        key: AppStorageKeys.token,
        defaultValue: '',
      );

  Future<String> get refreshToken async => appStorage.readSecure(
        key: AppStorageKeys.refreshToken,
        defaultValue: '',
      );

  bool get isLoggedIn => appStorage.read(
        key: AppStorageKeys.isLoggedIn,
        defaultValue: false,
      );

  // bool get isGuest => appStorage.read(
  //   key: AppStorageKeys.isGuest,
  //   defaultValue: true,
  // );

  bool get isGuest => !isLoggedIn;

  Future<Failure?> afterLoggedIn({
    required AuthData authData,
  }) async {
    var failuresMessage = '';

    await saveAuthUserData(
      authUserData: authData.user,
    );

    await saveTokens(
      tokens: authData.tokens,
    );

    if (failuresMessage.isNotEmpty) {
      return Failure(
        message: failuresMessage,
      );
    }

    return null;
  }

  Future<void> _handleAccountDisabled({
    required String message,
  }) async {
    // If it is already a guest, no need to logout again
    if (isGuest) {
      return;
    }

    // Local logout: remove data, clear Hive, etc.
    final subscribedTopics = await FcmTopicsUtils.getAll();
    await FcmTopicsUtils.unSubscribeTopics(
      topics: subscribedTopics,
    );

    await appStorage.removeAll();
    await appStorage.removeAllSecure();

    final path = AppFileUtils.getLearningDirectoryPath();
    await AppFileUtils.deleteDirectory(
      path,
    );

    await AppHiveUtils.clearBoxes(
      appHiveAdapters: AppHiveAdapterEnum.all,
      encryptionCipher: AppHiveConstants.encryptionCipher,
      path: AppHiveConstants.path,
      prefix: AppHiveConstants.prefix,
      suffix: AppHiveConstants.suffix,
    );

    final dashboardController = ref.read(
      dashboardControllerProvider.notifier,
    );
    dashboardController.updateSelectedPageKey(
      value: DashboardPageEnum.home.key,
    );

    // Navigate to login
    final router = ref.read(
      goRouterProvider,
    );

    // Clear navigation stack and go to login
    while (router.canPop()) {
      router.pop();
    }

    if (router.state.fullPath != AppRouterEnum.login.path) {
      await router.replace(
        AppRouterEnum.login.path,
      );
    }

    // Since we can't easily show a dialog from here without a context,
    // we rely on the caller to show it or use a global notification service if available.
    // However, in this app, we usually pass onFailure callbacks.
  }

  Future<void> login({
    required String email,
    required String password,
    String? pinCodeForTwoFactorAuthentication,
    required Future<void> Function(
      bool isTwoFactorAuthenticationRequired,
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final deviceInfo = await AppDeviceInfoUtils.getDeviceInfo();
    final formattedDeviceName = '${deviceInfo['manufacturer']} - ${deviceInfo['model']}';

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.postFormData(
      url: AppUrls.login,
      token: '',
      data: FormData.fromMap(
        {
          'email': email,
          'password': password,
          'device_name': formattedDeviceName,
          'pinCode': pinCodeForTwoFactorAuthentication ?? '',
        },
      ),
      onSuccess: (
        dynamic data,
      ) async {
        if (data is Map<String, dynamic> && data['status'] == 'requiresMfa') {
          await onSuccess(
            true,
            '',
          );
          return;
        }

        final token = data as String;

        final authUserDataFromApi = await _getUserFromApi(
          initialToken: token,
          onFailure: onFailure,
        );

        if (authUserDataFromApi != null) {
          await afterLoggedIn(
            authData: AuthData(
              user: authUserDataFromApi,
              tokens: AuthTokensData.defaultObject().copyWith(
                token: token,
              ),
            ),
          );

          // Reset 401 handling state after successful login
          ApiCaller.onLoginSuccess();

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
          //       isLoggingIn: false,
          //     );
          //
          //     onFailure(
          //       failure.message,
          //       DialogTypeEnum.error,
          //     );
          //   },
          // );
          await onSuccess(
            false,
            '',
          );
        }
      },
      onError: (
        String? key,
        String message,
      ) async {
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
      },
    );
  }

  Future<void> logout({
    bool isDeleteLogout = false,
    required void Function() onSuccess,
    required void Function(
      String message,
    ) onFailure,
  }) async {
    Future<void> logoutRemoveData() async {
      final subscribedTopics = await FcmTopicsUtils.getAll();

      await FcmTopicsUtils.unSubscribeTopics(
        topics: subscribedTopics,
      );

      await appStorage.removeAll();
      await appStorage.removeAllSecure();

      final path = AppFileUtils.getLearningDirectoryPath();
      await AppFileUtils.deleteDirectory(
        path,
      );

      await AppHiveUtils.clearBoxes(
        appHiveAdapters: AppHiveAdapterEnum.all,
        encryptionCipher: AppHiveConstants.encryptionCipher,
        path: AppHiveConstants.path,
        prefix: AppHiveConstants.prefix,
        suffix: AppHiveConstants.suffix,
      );

      final dashboardController = ref.read(
        dashboardControllerProvider.notifier,
      );
      dashboardController.updateSelectedPageKey(
        value: DashboardPageEnum.home.key,
      );
    }

    if (isDeleteLogout) {
      await logoutRemoveData();
      onSuccess();
      return;
    }

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    apiCaller.post(
      token: await token,
      url: AppUrls.logout,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        await logoutRemoveData();

        onSuccess();
      },
      onError: (
        String? key,
        String errorMessage,
      ) async {
        onFailure(
          errorMessage,
        );
      },
    );

    // Old logout via use case
    // final authInfoLogoutUseCase = ref.read(
    //   authInfoLogoutUseCaseProvider,
    // );
    //
    // final logoutResult = await authInfoLogoutUseCase.call(
    //   NoParams(),
    // );
    //
    // await logoutResult.fold(
    //   (Failure failure) async {
    //     onFailure(
    //       failure.message,
    //     );
    //   },
    //   (DataState<Unit> dataState) async {
    //     final subscribedTopics = await FcmTopicsUtils.getAll();
    //
    //     await FcmTopicsUtils.unSubscribeTopics(
    //       topics: subscribedTopics,
    //     );
    //
    //     await appStorage.removeAll();
    //     await appStorage.removeAllSecure();
    //
    //     final path = AppFileUtils.getLearningDirectoryPath();
    //     await AppFileUtils.deleteDirectory(
    //       path,
    //     );
    //
    //     await AppHiveUtils.clearBoxes(
    //       appHiveAdapters: AppHiveAdapterEnum.all,
    //       encryptionCipher: AppHiveConstants.encryptionCipher,
    //       path: AppHiveConstants.path,
    //       prefix: AppHiveConstants.prefix,
    //       suffix: AppHiveConstants.suffix,
    //     );
    //
    //     final dashboardController = ref.read(
    //       dashboardControllerProvider.notifier,
    //     );
    //     dashboardController.updateSelectedPageKey(
    //       value: DashboardPageEnum.home.key,
    //     );
    //
    //     onSuccess();
    //   },
    // );
  }

  Future<void> updateLastSeenStatus({
    Future<void> Function(
      Map<String, dynamic> startData,
    )? onStart,
    Future<void> Function(
      Map<String, dynamic> successData,
    )? onSuccess,
    Future<void> Function(
      Map<String, dynamic> failureData,
    )? onFailure,
  }) async {
    if (isGuest) {
      return;
    }

    await onStart?.call(
      {},
    );

    final usersInfoService = ref.read(
      usersInfoServiceProvider,
    );

    final result = await usersInfoService.updateUserLastSeen();
    await result.fold(
      (
        Failure failure,
      ) async {
        await onFailure?.call(
          {
            'message': failure.message,
            'dialogType': DialogTypeEnum.error,
          },
        );
      },
      (
        bool isSuccess,
      ) async {
        await onSuccess?.call(
          {
            'isSuccess': isSuccess,
          },
        );
      },
    );
  }

// Future<bool> get canRegister async => (await roles).any(
//       (element) => AuthRolesEnum.canRegister.contains(
//         element,
//       ),
//     );

  Future<AuthUserData?> _getUserFromApi({
    String? initialToken,
    Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    )? onFailure,
  }) async {
    AuthUserData? result;

    final apiCaller = ref.read(
      apiCallerProvider,
    );

    await apiCaller.get(
      url: AppUrls.user,
      token: initialToken ?? await token,
      onSuccess: (
        dynamic data,
      ) async {
        final user = AuthUserData.fromJson(
          data as Map<String, dynamic>,
        );

        // final updatedLocalUserData = localUserData?.copyWith(
        //   id: user.id,
        //   email: user.email,
        //   personalTitle: user.personalTitle,
        //   firstName: user.firstName,
        //   lastName: user.lastName,
        //   username: user.username,
        //   dateOfBirth: user.dateOfBirth,
        //   createdAt: user.createdAt,
        //   deletedAt: user.deletedAt,
        //   emailVerifiedAt: user.emailVerifiedAt,
        //   lastSeenAt: user.lastSeenAt,
        //   passwordUpdatedAt: user.passwordUpdatedAt,
        //   updatedAt: user.updatedAt,
        //   unreadMessagesCount: user.unreadMessagesCount,
        //   bio: user.bio,
        //   residenceLocation: user.residenceLocation,
        //   isOnlineVisible: user.isOnlineVisible,
        //   isTwoFactorAuthEnabled: user.isTwoFactorAuthEnabled,
        //   profilePicture: user.profilePicture,
        // );

        // if (updatedLocalUserData != null) {
        //   authService.saveAuthUserData(
        //     authUserData: updatedLocalUserData,
        //   );
        // }
        result = user;
      },
      onError: (
        String? key,
        String errorMessage,
      ) async {
        final isAccountDisabled =
            errorMessage.contains('لقد تم تعطيل حسابك') || errorMessage.contains('Account is disabled') || errorMessage.contains('Suspended');

        final displayMessage = isAccountDisabled
            ? ref
                .read(
                  appLocalizationsProvider,
                )
                .accountDisabled
            : errorMessage;

        if (onFailure != null) {
          await onFailure(
            displayMessage,
            DialogTypeEnum.error,
          );
        } else if (isAccountDisabled) {
          await _handleAccountDisabled(
            message: errorMessage,
          );
        }
      },
    );

    return result;
  }
}
