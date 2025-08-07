import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';

import '../../domain/services/platform_initialization_service.dart';

class PlatformInitializationWindowsServiceImpl implements PlatformInitializationService {
  PlatformInitializationWindowsServiceImpl();

  @override
  Future<Either<Failure, DataState<Unit>>> initialize({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    required int? userId,
    required bool withRegisterAdapters,
  }) async {
    try {
      return Future.value(
        Right(
          DataState.done(
            data: unit,
            key: '',
            message: '',
          ),
        ),
      );
    } catch (error, stackTrace) {
      // ErrorTrackingService.instance.trackError(
      //   featureName: FeatureNameEnum.platformInit,
      //   error,
      //   stackTrace: stackTrace,
      // );

      return Left(
        Failure(
          message: error.toString(),
        ),
      );
    }
  }
}
