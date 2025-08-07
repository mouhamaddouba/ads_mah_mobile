import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';

abstract class PlatformInitializationService {
  Future<Either<Failure, DataState<Unit>>> initialize({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    required int? userId,
    required bool withRegisterAdapters,
  });
}
