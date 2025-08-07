import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../repositories/auth_info_repository.dart';

class AuthInfoChangeEmailUseCase extends UseCase<DataState<Unit>, Params> {
  final AuthInfoRepository _repository;

  AuthInfoChangeEmailUseCase({
    required AuthInfoRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.changeEmail(
      email: params.email,
    );
  }
}

class Params {
  final String email;

  Params({
    required this.email,
  });
}
