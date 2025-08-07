import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/category_type.dart';

abstract class CategoryTypesRepository {
  Future<Either<Failure, DataState<List<CategoryType>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool? isPrimary,
  });
}
