import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/field.dart';
import '../repositories/fields_repository.dart';

class FieldsGetAllUseCase extends UseCase<DataState<List<Field>>, Params> {
  final FieldsRepository _repository;

  FieldsGetAllUseCase({
    required FieldsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<Field>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      search: params.search,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String? search;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.search,
  });
}
