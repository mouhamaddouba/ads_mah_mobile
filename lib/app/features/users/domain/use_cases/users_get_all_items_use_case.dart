import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/user.dart';
import '../repositories/users_repository.dart';

class UsersGetAllItemsUseCase extends UseCase<DataState<List<User>>, Params> {
  final UsersRepository _repository;

  UsersGetAllItemsUseCase({
    required UsersRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<User>>>> call(
    Params params,
  ) {
    return _repository.getAllItems(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      search: params.search,
      roles: params.roles,
      departmentsCodes: params.departmentsCodes,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String? search;
  final String? roles;
  final String? departmentsCodes;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.search,
    required this.roles,
    required this.departmentsCodes,
  });
}
