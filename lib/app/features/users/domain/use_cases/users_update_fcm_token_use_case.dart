import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../repositories/users_repository.dart';

class UsersUpdateFcmTokenUseCase extends UseCase<DataState<Unit>, Params> {
  final UsersRepository _repository;

  UsersUpdateFcmTokenUseCase({
    required UsersRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.updateFcmToken(
      fcmToken: params.fcmToken,
    );
  }
}

class Params {
  final String fcmToken;

  Params({
    required this.fcmToken,
  });
}
