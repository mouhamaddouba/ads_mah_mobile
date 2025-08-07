import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/category_type.dart';
import '../repositories/category_types_repository.dart';

class CategoryTypesGetAllUseCase extends UseCase<DataState<List<CategoryType>>, Params> {
  final CategoryTypesRepository _repository;

  CategoryTypesGetAllUseCase({
    required CategoryTypesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<CategoryType>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      search: params.search,
      isPrimary: params.isPrimary,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String? search;
  final bool? isPrimary;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.search,
    required this.isPrimary,
  });
}
