import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/utils/app_hive_utils.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/values/constants/app_hive_constants.dart';
import 'package:ads_mah_mobile/app/core/notifications/fcm/fcm_topics_utils.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth_info/providers/auth_info_logout_use_case_provider.dart';
import '../core/values/enums/auth_roles_enum.dart';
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
    return appStorage.write(
      key: AppStorageKeys.isLoggedIn,
      value: value,
    );
  }

  Future<void> updateUser({
    required String nickName,
    required Media? image,
  }) async {
    var currentAuthUserData = await _authData;
    currentAuthUserData = currentAuthUserData?.copyWith(
      nickName: nickName,
      image: image,
      clearImage: image == null,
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

    if (encodedData == null) {
      return null;
    }

    return AuthUserData.fromJson(
      encodedData,
    );
  }

  Future<AuthUserData?> get user async {
    final authUserData = await _authData;
    return authUserData;
  }

  Future<String> get id async => (await user)?.id ?? '';

  Future<String> get nickName async => (await user)?.nickName ?? '';

  Future<String> get email async => (await user)?.email ?? '';

  Future<String> get phoneNumber async => (await user)?.phoneNumber ?? '';

  Future<List<String>> get topics async => (await user)?.topics ?? [];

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

  Future<AuthUserData?> getAuthUserData() async => await _authData;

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

  Future<void> logout({
    required void Function() onSuccess,
    required void Function(
      String message,
    ) onFailure,
  }) async {
    final authInfoLogoutUseCase = ref.read(
      authInfoLogoutUseCaseProvider,
    );

    final logoutResult = await authInfoLogoutUseCase.call(
      NoParams(),
    );

    await logoutResult.fold(
      (Failure failure) async {
        onFailure(
          failure.message,
        );
      },
      (DataState<Unit> dataState) async {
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

        onSuccess();
      },
    );
  }

  Future<List<String>> get roles async => (await user)?.roles ?? [];

  Future<bool> get isAgent async => (await roles).contains(
        AuthRolesEnum.agent.key,
      );

  Future<bool> get isGuest async => (await roles).contains(
        AuthRolesEnum.guest.key,
      );

  Future<bool> get isOwner async => (await roles).contains(
        AuthRolesEnum.owner.key,
      );

  Future<bool> get isBuyer async => (await roles).contains(
        AuthRolesEnum.buyer.key,
      );

  // Future<bool> get canRegister async => (await roles).any(
  //       (element) => AuthRolesEnum.canRegister.contains(
  //         element,
  //       ),
  //     );
}
