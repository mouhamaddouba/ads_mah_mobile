import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/user.dart';

abstract class UsersRepository {
  Future<Either<Failure, DataState<Unit>>> updateFcmToken({
    required String fcmToken,
  });

  Future<Either<Failure, DataState<List<User>>>> getAllItems({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required String? roles,
    required String? departmentsCodes,
  });
}
