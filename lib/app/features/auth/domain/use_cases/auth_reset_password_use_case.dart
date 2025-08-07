import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/repositories/auth_repository.dart';

class AuthResetPasswordUseCase extends UseCase<DataState<Unit>, Params> {
  final AuthRepository _repository;

  AuthResetPasswordUseCase({
    required AuthRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.resetPassword(
      email: params.email,
      phoneNumber: params.phoneNumber,
      byEmail: params.byEmail,
      code: params.code,
      newPassword: params.newPassword,
      deviceId: params.deviceId,
      usedAppVersion: params.usedAppVersion,
    );
  }
}

class Params {
  final String email;
  final String phoneNumber;
  final bool byEmail;
  final String code;
  final String newPassword;
  final String deviceId;
  final String usedAppVersion;

  Params({
    required this.email,
    required this.phoneNumber,
    required this.byEmail,
    required this.code,
    required this.newPassword,
    required this.deviceId,
    required this.usedAppVersion,
  });
}
