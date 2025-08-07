import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/auth_data.dart';
import '../../domain/entities/mappers/auth_mappers.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/remote/request/auth_confirm_request_dto.dart';
import '../models/remote/request/auth_forgot_password_request_dto.dart';
import '../models/remote/request/auth_login_as_guest_request_dto.dart';
import '../models/remote/request/auth_login_request_dto.dart';
import '../models/remote/request/auth_register_request_dto.dart';
import '../models/remote/request/auth_resend_confirm_code_request_dto.dart';
import '../models/remote/request/auth_reset_password_request_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<Unit>>> register({
    required String nickName,
    required String email,
    required String countryCode,
    required String phoneNumber,
    required String password,
    required String role,
    required String deviceId,
    required String usedAppVersion,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.register(
        data: AuthRegisterRequestDto(
          nickName: nickName,
          email: email,
          countryCode: countryCode,
          phoneNumber: phoneNumber,
          password: password,
          role: role,
          deviceId: deviceId,
          usedAppVersion: usedAppVersion,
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
  Future<Either<Failure, DataState<AuthData>>> login({
    required String email,
    required String phoneNumber,
    required String password,
    required bool byEmail,
    required String deviceId,
    required String usedAppVersion,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.login(
        data: AuthLoginRequestDto(
          email: email,
          phoneNumber: phoneNumber,
          password: password,
          byEmail: byEmail,
          deviceId: deviceId,
          usedAppVersion: usedAppVersion,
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
  Future<Either<Failure, DataState<AuthData>>> loginAsGuest({
    required String? deviceId,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.loginAsGuest(
          data: AuthLoginAsGuestRequestDto(
        deviceId: deviceId,
      ));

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
  Future<Either<Failure, DataState<Unit>>> confirm({
    required String email,
    required String phoneNumber,
    required bool byEmail,
    required String code,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.confirm(
        data: AuthConfirmRequestDto(
          email: email,
          phoneNumber: phoneNumber,
          byEmail: byEmail,
          code: code,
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
  Future<Either<Failure, DataState<Unit>>> forgotPassword({
    required String email,
    required String phoneNumber,
    required bool byEmail,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }
      final remoteDataState = await _remoteDataSource.forgotPassword(
        data: AuthForgotPasswordRequestDto(
          email: email,
          phoneNumber: phoneNumber,
          byEmail: byEmail,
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
  Future<Either<Failure, DataState<Unit>>> resendConfirmCode({
    required String email,
    required String phoneNumber,
    required bool byEmail,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.resendConfirmCode(
        data: AuthResendConfirmCodeRequestDto(
          email: email,
          phoneNumber: phoneNumber,
          byEmail: byEmail,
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
  Future<Either<Failure, DataState<Unit>>> resetPassword({
    required String email,
    required String phoneNumber,
    required bool byEmail,
    required String code,
    required String newPassword,
    required String deviceId,
    required String usedAppVersion,
  }) async {
    try {
      final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
      if (!isConnected) {
        return Left(
          NoInternetConnectionFailure(),
        );
      }

      final remoteDataState = await _remoteDataSource.resetPassword(
        data: AuthResetPasswordRequestDto(
          email: email,
          phoneNumber: phoneNumber,
          byEmail: byEmail,
          code: code,
          newPassword: newPassword,
          deviceId: deviceId,
          usedAppVersion: usedAppVersion,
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
}
