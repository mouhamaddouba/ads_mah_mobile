import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/auth_info_profile_data.dart';
import '../entities/auth_info_user_data.dart';
import '../repositories/auth_info_repository.dart';

class AuthInfoProfileUseCase extends UseCase<DataState<AuthInfoProfileData>, NoParams> {
  final AuthInfoRepository _repository;

  AuthInfoProfileUseCase({
    required AuthInfoRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<AuthInfoProfileData>>> call(
    NoParams params,
  ) {
    return _repository.profile();
  }
}

class Params {
  Params();
}
