import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/repositories/auth_repository.dart';

class AuthResendConfirmCodeUseCase extends UseCase<DataState<Unit>, Params> {
  final AuthRepository _repository;

  AuthResendConfirmCodeUseCase({
    required AuthRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.resendConfirmCode(
      email: params.email,
      phoneNumber: params.phoneNumber,
      byEmail: params.byEmail,
    );
  }
}

class Params {
  final String email;
  final String phoneNumber;
  final bool byEmail;

  Params({
    required this.email,
    required this.phoneNumber,
    required this.byEmail,
  });
}
