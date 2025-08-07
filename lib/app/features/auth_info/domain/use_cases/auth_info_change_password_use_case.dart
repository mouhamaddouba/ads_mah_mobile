import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/auth_info_data.dart';
import '../repositories/auth_info_repository.dart';

class AuthInfoChangePasswordUseCase extends UseCase<DataState<AuthInfoData>, Params> {
  final AuthInfoRepository _repository;

  AuthInfoChangePasswordUseCase({
    required AuthInfoRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<AuthInfoData>>> call(
    Params params,
  ) {
    return _repository.changePassword(
      oldPassword: params.oldPassword,
      newPassword: params.newPassword,
    );
  }
}

class Params {
  final String oldPassword;
  final String newPassword;

  Params({
    required this.oldPassword,
    required this.newPassword,
  });
}
