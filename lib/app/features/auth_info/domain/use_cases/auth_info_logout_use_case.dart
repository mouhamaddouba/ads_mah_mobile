import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../repositories/auth_info_repository.dart';

class AuthInfoLogoutUseCase extends UseCase<DataState<Unit>, NoParams> {
  final AuthInfoRepository _repository;

  AuthInfoLogoutUseCase({
    required AuthInfoRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    NoParams params,
  ) {
    return _repository.logout();
  }
}
