import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../../../../categories/domain/entities/category.dart';
import '../repositories/categories_repository.dart';

class CategoriesGetAllUseCase extends UseCase<DataState<List<Category>>, Params> {
  final CategoriesRepository _repository;

  CategoriesGetAllUseCase({
    required CategoriesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<Category>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      categoryTypeId: params.categoryTypeId,
      parentId: params.parentId,
      storeId: params.storeId,
      search: params.search,
      isFavorite: params.isFavorite,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String? categoryTypeId;
  final String? parentId;
  final String? storeId;
  final String? search;
  final bool? isFavorite;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.categoryTypeId,
    required this.parentId,
    required this.storeId,
    required this.search,
    required this.isFavorite,
  });
}