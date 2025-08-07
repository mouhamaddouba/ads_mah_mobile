import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/firebase/firebase_crashlytics_utils.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_db.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../domain/services/platform_initialization_service.dart';

class PlatformInitializationUniversalServiceImpl implements PlatformInitializationService {
  PlatformInitializationUniversalServiceImpl();

  @override
  Future<Either<Failure, DataState<Unit>>> initialize({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    required int? userId,
    required bool withRegisterAdapters,
  }) async {
    try {
      _registerErrorHandlers();

      // In main.dart
      // await _initStorage();

      await _initDb(
        appHiveAdapters: appHiveAdapters,
        userId: userId,
        withRegisterAdapters: withRegisterAdapters,
      );

      AppFileUtils.appDirectoryPath = await AppFileUtils.getAppFilesDirectoryPath();

      return Future.value(
        Right(
          DataState.done(
            data: unit,
            key: '',
            message: '',
          ),
        ),
      );
    } catch (exception, stackTrace) {
      AppLogUtils.errorLog(
        message: exception.toString(),
        exception: exception,
        stackTrace: stackTrace,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }

  Future<void> _initStorage() async {
    // In main.dart
    // await GetStorage.init(
    //   AppConstants.storageToken,
    // );
  }

  Future<void> _initDb({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    required int? userId,
    required bool withRegisterAdapters,
  }) async {
    await AppHiveDb.getInstance().initHiveDb(
      appHiveAdapters: appHiveAdapters,
      userId: userId,
      withRegisterAdapters: withRegisterAdapters,
    );
  }

  void _registerErrorHandlers() {
    FlutterError.onError = (
      FlutterErrorDetails errorDetails,
    ) {
      FirebaseCrashlyticsUtils.recordFlutterError(
        errorDetails: errorDetails,
        isFatal: true,
      );

      FlutterError.presentError(
        errorDetails,
      );

      AppLogUtils.errorLog(
        exception: errorDetails.exception,
      );
    };

    PlatformDispatcher.instance.onError = (
      Object error,
      StackTrace stackTrace,
    ) {
      FirebaseCrashlyticsUtils.recordError(
        error: error,
        stackTrace: stackTrace,
        isFatal: true,
      );

      AppLogUtils.errorLog(
        exception: error,
        message: error.toString(),
        stackTrace: stackTrace,
      );

      return false;
    };

    ErrorWidget.builder = (
      FlutterErrorDetails details,
    ) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.red01,
          title: Text(
            'An error occurred'.hardcoded,
          ),
        ),
        backgroundColor: AppColors.red01,
        body: SingleChildScrollView(
          child: AppTextWidget(
            details.toString(),
            textColor: AppColors.white01,
            textDirection: TextDirection.ltr,
          ),
        ),
      );
    };
  }
}
