import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/repositories/auth_repository.dart';

class AuthConfirmUseCase extends UseCase<DataState<Unit>, Params> {
  final AuthRepository _repository;

  AuthConfirmUseCase({
    required AuthRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.confirm(
      email: params.email,
      phoneNumber: params.phoneNumber,
      byEmail: params.byEmail,
      code: params.code,
    );
  }
}

class Params {
  final String email;
  final String phoneNumber;
  final bool byEmail;
  final String code;

  Params({
    required this.email,
    required this.phoneNumber,
    required this.byEmail,
    required this.code,
  });
}
