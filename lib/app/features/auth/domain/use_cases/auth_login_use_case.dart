import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/repositories/auth_repository.dart';

import '../entities/auth_data.dart';

class AuthLoginUseCase extends UseCase<DataState<AuthData>, Params> {
  final AuthRepository _repository;

  AuthLoginUseCase({
    required AuthRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<AuthData>>> call(
    Params params,
  ) {
    return _repository.login(
      email: params.email,
      phoneNumber: params.phoneNumber,
      password: params.password,
      byEmail: params.byEmail,
      deviceId: params.deviceId,
      usedAppVersion: params.usedAppVersion,
    );
  }
}

class Params {
  final String email;
  final String phoneNumber;
  final String password;
  final bool byEmail;
  final String deviceId;
  final String usedAppVersion;

  Params({
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.byEmail,
    required this.deviceId,
    required this.usedAppVersion,
  });
}
