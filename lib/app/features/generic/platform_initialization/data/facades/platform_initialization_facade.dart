import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';
import 'package:universal_io/io.dart';

import '../../domain/services/platform_initialization_service.dart';
import '../services/platform_initialization_android_service_impl.dart';
import '../services/platform_initialization_universal_service_impl.dart';
import '../services/platform_initialization_windows_service_impl.dart';

class PlatformInitializationFacade implements PlatformInitializationService {
  final PlatformInitializationUniversalServiceImpl _universalImpl;
  final PlatformInitializationAndroidServiceImpl _androidImpl;
  final PlatformInitializationWindowsServiceImpl _windowsImpl;

  PlatformInitializationFacade()
      : _universalImpl = PlatformInitializationUniversalServiceImpl(),
        _androidImpl = PlatformInitializationAndroidServiceImpl(),
        _windowsImpl = PlatformInitializationWindowsServiceImpl();

  @override
  Future<Either<Failure, DataState<Unit>>> initialize({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    required int? userId,
    required bool withRegisterAdapters,
  }) async {
    try {
      Failure? facadeFailure;

      final universalResult = await _universalImpl.initialize(
        appHiveAdapters: appHiveAdapters,
        userId: userId,
        withRegisterAdapters: withRegisterAdapters,
      );

      universalResult.fold(
        (Failure failure) => facadeFailure = failure,
        (DataState<Unit> dataState) => null,
      );

      if (facadeFailure != null) {
        return Left(
          facadeFailure!,
        );
      }

      if (Platform.isAndroid) {
        final androidResult = await _androidImpl.initialize(
          appHiveAdapters: appHiveAdapters,
          userId: userId,
          withRegisterAdapters: withRegisterAdapters,
        );

        androidResult.fold(
          (Failure failure) => facadeFailure = failure,
          (DataState<Unit> dataState) => null,
        );

        if (facadeFailure != null) {
          return Left(
            facadeFailure!,
          );
        }
      }

      if (Platform.isWindows) {
        final windowsResult = await _windowsImpl.initialize(
          appHiveAdapters: appHiveAdapters,
          userId: userId,
          withRegisterAdapters: withRegisterAdapters,
        );

        windowsResult.fold(
          (Failure failure) => facadeFailure = failure,
          (DataState<Unit> dataState) => null,
        );

        if (facadeFailure != null) {
          return Left(
            facadeFailure!,
          );
        }
      }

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
