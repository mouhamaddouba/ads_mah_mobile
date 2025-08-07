import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/address.dart';
import '../repositories/addresses_repository.dart';

class AddressesGetUseCase extends UseCase<DataState<Address>, Params> {
  final AddressesRepository _repository;

  AddressesGetUseCase({
    required AddressesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Address>>> call(
    Params params,
  ) {
    return _repository.get(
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
