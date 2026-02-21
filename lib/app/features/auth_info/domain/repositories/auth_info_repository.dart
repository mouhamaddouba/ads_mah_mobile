import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../entities/auth_info_data.dart';
import '../entities/auth_info_profile_data.dart';
import '../entities/auth_info_user_data.dart';

abstract class AuthInfoRepository {
  Future<Either<Failure, DataState<AuthInfoProfileData>>> profile();

  Future<Either<Failure, DataState<AuthInfoData>>> update({
    required String username,
    required bool twoFactorEnabled,
    int? governorateId,
    int? cityId,
    int? areaId,
  });

  Future<Either<Failure, DataState<AuthInfoData>>> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<Either<Failure, DataState<Unit>>> changePhoneNumber({
    required String countryCode,
    required String newPhoneNumber,
  });

  Future<Either<Failure, DataState<AuthInfoData>>> confirmNewPhoneNumber({
    required String countryCode,
    required String newPhoneNumber,
    required String code,
  });

  Future<Either<Failure, DataState<Unit>>> changeEmail({
    required String email,
  });

  Future<Either<Failure, DataState<AuthInfoData>>> confirmNewEmail({
    required String email,
    required String code,
  });

  Future<Either<Failure, DataState<Unit>>> logout();
}
