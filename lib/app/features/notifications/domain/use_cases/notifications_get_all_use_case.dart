import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/notification.dart';
import '../repositories/notifications_repository.dart';

class NotificationsGetAllUseCase extends UseCase<DataState<List<Notification>>, Params> {
  final NotificationsRepository _repository;

  NotificationsGetAllUseCase({
    required NotificationsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<Notification>>>> call(
    Params params,
  ) {
    return _repository.getAll(
      pageSize: params.pageSize,
      pageNumber: params.pageNumber,
      withPaging: params.withPaging,
      withDeleted: params.withDeleted,
      search: params.search,
      topic: params.topic,
      type: params.type,
    );
  }
}

class Params {
  final int pageSize;
  final int pageNumber;
  final bool withPaging;
  final String search;
  final bool withDeleted;
  final String topic;
  final String type;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.search,
    required this.withDeleted,
    required this.topic,
    required this.type,
  });
}
