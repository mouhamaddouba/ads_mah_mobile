import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/auth_info/domain/entities/mappers/auth_info_data_mappers.dart';
import 'package:ads_mah_mobile/app/features/auth_info/domain/entities/mappers/auth_info_profile_data_mappers.dart';
import 'package:ads_mah_mobile/app/features/auth_info/domain/entities/mappers/auth_info_user_mappers.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../../../auth/application/auth_service.dart';
import '../../domain/entities/auth_info_data.dart';
import '../../domain/entities/auth_info_device_data.dart';
import '../../domain/entities/auth_info_profile_data.dart';
import '../../domain/entities/auth_info_user_data.dart';
import '../../domain/repositories/auth_info_repository.dart';
import '../data_sources/auth_info_remote_data_source.dart';
import '../models/remote/request/auth_info_change_email_request_dto.dart';
import '../models/remote/request/auth_info_change_password_request_dto.dart';
import '../models/remote/request/auth_info_change_phone_number_request_dto.dart';
import '../models/remote/request/auth_info_confirm_new_email_request_dto.dart';
import '../models/remote/request/auth_info_confirm_new_phone_number_request_dto.dart';
import '../models/remote/request/auth_info_update_request_dto.dart';

class AuthInfoRepositoryImpl implements AuthInfoRepository {
  final AuthInfoRemoteDataSource _remoteDataSource;
  final AuthService _service;

  AuthInfoRepositoryImpl({
    required AuthInfoRemoteDataSource remoteDataSource,
    required AuthService service,
  })  : _remoteDataSource = remoteDataSource,
        _service = service;

  @override
  Future<Either<Failure, DataState<AuthInfoProfileData>>> profile() async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        final localUserData = await _service.getAuthUserData();

        if (localUserData == null) {
          return Left(
            NoInternetConnectionFailure(),
          );
        }

        return Right(
          DataState.done(
            data: AuthInfoProfileData(
              user: AuthInfoUserData(
                // id: localUserData.id,
                id: '',
                // username: localUserData.username,
                username: '',
                // email: localUserData.email,
                email: '',
                // phoneNumber: localUserData.phoneNumber,
                phoneNumber: '',
                // countryCode: 'localUserData.countryCode',
                countryCode: '',
              ),
              device: AuthInfoDeviceData.defaultObj(),
            ),
            key: '',
            message: '',
          ),
        );
      }

      final remoteDataState = await _remoteDataSource.profile();

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<AuthInfoData>>> update({
    required String username,
    required bool twoFactorEnabled,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.update(
        data: AuthInfoUpdateRequestDto(
          username: username,
          twoFactorEnabled: twoFactorEnabled,
        ),
      );

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<AuthInfoData>>> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.changePassword(
        data: AuthInfoChangePasswordRequestDto(
          oldPassword: oldPassword,
          newPassword: newPassword,
        ),
      );

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<Unit>>> changePhoneNumber({
    required String countryCode,
    required String newPhoneNumber,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.changePhoneNumber(
        data: AuthInfoChangePhoneNumberRequestDto(
          countryCode: countryCode,
          newPhoneNumber: newPhoneNumber,
        ),
      );

      return Right(
        DataState.done(
          data: unit,
          key: remoteDataState!.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<AuthInfoData>>> confirmNewPhoneNumber({
    required String countryCode,
    required String newPhoneNumber,
    required String code,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.confirmNewPhoneNumber(
        data: AuthInfoConfirmNewPhoneNumberRequestDto(
          countryCode: countryCode,
          newPhoneNumber: newPhoneNumber,
          code: code,
        ),
      );

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<Unit>>> changeEmail({
    required String email,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.changeEmail(
        data: AuthInfoChangeEmailRequestDto(
          email: email,
        ),
      );

      return Right(
        DataState.done(
          data: unit,
          key: remoteDataState!.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<AuthInfoData>>> confirmNewEmail({
    required String email,
    required String code,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.confirmNewEmail(
        data: AuthInfoConfirmNewEmailRequestDto(
          email: email,
          code: code,
        ),
      );

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  @override
  Future<Either<Failure, DataState<Unit>>> logout() async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.logout();

      return Right(
        DataState.done(
          data: unit,
          key: remoteDataState!.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }
}