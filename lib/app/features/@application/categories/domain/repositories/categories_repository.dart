import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import '../../../../categories/domain/entities/category.dart';

abstract class CategoriesRepository {
  Future<Either<Failure, DataState<List<Category>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? categoryTypeId,
    required String? parentId,
    required String? storeId,
    required String? search,
    required bool? isFavorite,
  });
}