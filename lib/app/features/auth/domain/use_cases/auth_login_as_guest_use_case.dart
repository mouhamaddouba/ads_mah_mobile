import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/repositories/auth_repository.dart';

import '../entities/auth_data.dart';

class AuthLoginAsGuestUseCase extends UseCase<DataState<AuthData>, Params> {
  final AuthRepository _repository;

  AuthLoginAsGuestUseCase({
    required AuthRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<AuthData>>> call(
    Params params,
  ) {
    return _repository.loginAsGuest(
      deviceId: params.deviceId,
    );
  }
}

class Params {
  final String? deviceId;

  Params({
    required this.deviceId,
  });
}
