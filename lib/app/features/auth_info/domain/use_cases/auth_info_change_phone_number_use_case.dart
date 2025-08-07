import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../repositories/auth_info_repository.dart';

class AuthInfoChangePhoneNumberUseCase extends UseCase<DataState<Unit>, Params> {
  final AuthInfoRepository _repository;

  AuthInfoChangePhoneNumberUseCase({
    required AuthInfoRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.changePhoneNumber(
      countryCode: params.countryCode,
      newPhoneNumber: params.newPhoneNumber,
    );
  }
}

class Params {
  final String countryCode;
  final String newPhoneNumber;

  Params({
    required this.countryCode,
    required this.newPhoneNumber,
  });
}
