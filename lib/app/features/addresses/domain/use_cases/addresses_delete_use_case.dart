import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../repositories/addresses_repository.dart';

class AddressesDeleteUseCase extends UseCase<DataState<Unit>, Params> {
  final AddressesRepository _repository;

  AddressesDeleteUseCase({
    required AddressesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) {
    return _repository.delete(
      id: params.id,
    );
  }
}

class Params {
  final String id;

  Params({
    required this.id,
  });
}
