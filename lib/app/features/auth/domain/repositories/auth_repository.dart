import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/auth_data.dart';

abstract class AuthRepository {
  Future<Either<Failure, DataState<Unit>>> register({
    required String nickName,
    required String email,
    required String countryCode,
    required String phoneNumber,
    required String password,
    required String role,
    required String deviceId,
    required String usedAppVersion,
  });

  Future<Either<Failure, DataState<AuthData>>> login({
    required String email,
    required String phoneNumber,
    required String password,
    required bool byEmail,
    required String deviceId,
    required String usedAppVersion,
  });

  Future<Either<Failure, DataState<AuthData>>> loginAsGuest({
    required String? deviceId,
  });

  Future<Either<Failure, DataState<Unit>>> confirm({
    required String email,
    required String phoneNumber,
    required bool byEmail,
    required String code,
  });

  Future<Either<Failure, DataState<Unit>>> resendConfirmCode({
    required String email,
    required String phoneNumber,
    required bool byEmail,
  });

  Future<Either<Failure, DataState<Unit>>> forgotPassword({
    required String email,
    required String phoneNumber,
    required bool byEmail,
  });

  Future<Either<Failure, DataState<Unit>>> resetPassword({
    required String email,
    required String phoneNumber,
    required bool byEmail,
    required String code,
    required String newPassword,
    required String deviceId,
    required String usedAppVersion,
  });
}
