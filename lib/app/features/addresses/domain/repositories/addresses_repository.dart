import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/address.dart';

abstract class AddressesRepository {
  Future<Either<Failure, DataState<List<Address>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
  });

  Future<Either<Failure, DataState<Address>>> get({
    required String id,
  });

  Future<Either<Failure, DataState<Unit>>> delete({
    required String id,
  });

  Future<Either<Failure, DataState<Address>>> upsert({
    required String id,
    required String? title,
    required double? locationLongitude,
    required double? locationLatitude,
    required String? streetName,
    required String? buildingName,
    required String? floor,
  });
}
