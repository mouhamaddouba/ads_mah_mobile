import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/address.dart';
import '../repositories/addresses_repository.dart';

class AddressesGetAllUseCase extends UseCase<DataState<List<Address>>, Params> {
  final AddressesRepository _repository;

  AddressesGetAllUseCase({
    required AddressesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<Address>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
  });
}
