import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/field.dart';

abstract class FieldsRepository {
  Future<Either<Failure, DataState<List<Field>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
  });
}
