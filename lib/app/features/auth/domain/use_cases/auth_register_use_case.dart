import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/repositories/auth_repository.dart';

class AuthRegisterUseCase extends UseCase<DataState<Unit>, Params> {
  final AuthRepository _repository;

  AuthRegisterUseCase({
    required AuthRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.register(
      nickName: params.nickName,
      email: params.email,
      countryCode: params.countryCode,
      phoneNumber: params.phoneNumber,
      password: params.password,
      role: params.role,
      deviceId: params.deviceId,
      usedAppVersion: params.usedAppVersion,
    );
  }
}

class Params {
  final String nickName;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String password;
  final String role;
  final String deviceId;
  final String usedAppVersion;

  Params({
    required this.nickName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.password,
    required this.role,
    required this.deviceId,
    required this.usedAppVersion,
  });
}
