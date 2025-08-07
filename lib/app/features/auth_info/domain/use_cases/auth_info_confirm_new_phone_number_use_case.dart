import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/auth_info_data.dart';
import '../repositories/auth_info_repository.dart';

class AuthInfoConfirmNewPhoneNumberUseCase extends UseCase<DataState<AuthInfoData>, Params> {
  final AuthInfoRepository _repository;

  AuthInfoConfirmNewPhoneNumberUseCase({
    required AuthInfoRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<AuthInfoData>>> call(
    Params params,
  ) {
    return _repository.confirmNewPhoneNumber(
      countryCode: params.countryCode,
      newPhoneNumber: params.newPhoneNumber,
      code: params.code,
    );
  }
}

class Params {
  final String countryCode;
  final String newPhoneNumber;
  final String code;

  Params({
    required this.countryCode,
    required this.newPhoneNumber,
    required this.code,
  });
}
