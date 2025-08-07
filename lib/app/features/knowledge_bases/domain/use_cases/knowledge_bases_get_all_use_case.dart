import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/knowledge_base.dart';
import '../repositories/knowledge_bases_repository.dart';

class KnowledgeBasesGetAllUseCase extends UseCase<DataState<List<KnowledgeBase>>, Params> {
  final KnowledgeBasesRepository _repository;

  KnowledgeBasesGetAllUseCase({
    required KnowledgeBasesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<List<KnowledgeBase>>>> call(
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
  final String search;

  Params({
    required this.pageSize,
    required this.pageNumber,
    required this.withPaging,
    required this.search,
  });
}
