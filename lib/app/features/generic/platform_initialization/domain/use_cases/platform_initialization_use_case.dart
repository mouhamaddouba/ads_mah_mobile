import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:equatable/equatable.dart';

import '../services/platform_initialization_service.dart';

class PlatformInitializationUseCase extends UseCase<DataState<Unit>, Params> {
  final PlatformInitializationService _service;

  PlatformInitializationUseCase({
    required PlatformInitializationService service,
  }) : _service = service;

  @override
  Future<Either<Failure, DataState<Unit>>> call(
    Params params,
  ) async {
    return await _service.initialize(
      appHiveAdapters: params.appHiveAdapters,
      userId: params.userId,
      withRegisterAdapters: params.withRegisterAdapters,
    );
  }
}

class Params extends Equatable {
  final List<AppHiveAdapterEnum> appHiveAdapters;
  final int? userId;
  final bool withRegisterAdapters;

  const Params({
    required this.appHiveAdapters,
    required this.userId,
    required this.withRegisterAdapters,
  });

  @override
  List<Object?> get props => [
        appHiveAdapters,
        userId,
        withRegisterAdapters,
      ];
}
