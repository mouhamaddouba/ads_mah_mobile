import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_boxes_openers.dart';
import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
import 'package:hive/hive.dart';

import '../app_hive_adapter_enum.dart';

abstract class AppHiveUtils {
  static String getBoxName({
    required String prefix,
    required String name,
    required String suffix,
  }) =>
      '$prefix$name$suffix';

  static Future<Either<Failure, Box<T>>> openBox<T>({
    required AppHiveAdapterEnum appHiveAdapter,
    HiveAesCipher? encryptionCipher,
    String path = '',
    String prefix = '',
    String suffix = '',
  }) async {
    try {
      late final Box<T> box;

      final boxName = getBoxName(
        prefix: prefix,
        name: appHiveAdapter.boxName,
        suffix: suffix,
      );

      final isOpen = Hive.isBoxOpen(
        boxName,
      );

      if (isOpen) {
        box = Hive.box<T>(
          boxName,
        );
      } else {
        box = await Hive.openBox<T>(
          boxName,
          encryptionCipher: encryptionCipher,
          path: path,
        );
      }

      return Right(
        box,
      );
    } catch (exception) {
      return Left(
        LocalFailure(
          message: 'Error opening box for ${appHiveAdapter.boxName}: $exception',
        ),
      );
    }
  }

  static Future<Map<String, Box<dynamic>>> openBoxes({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    HiveAesCipher? encryptionCipher,
    String path = '',
    String prefix = '',
    String suffix = '',
  }) async {
    if (appHiveAdapters.isEmpty) {
      return {};
    }

    final openedBoxes = <String, Box<dynamic>>{};
    final errorMessages = <String>[];

    final futures = appHiveAdapters.map(
      (appHiveAdapter) async {
        try {
          final boxName = getBoxName(
            prefix: prefix,
            name: appHiveAdapter.boxName,
            suffix: suffix,
          );

          final result = await AppHiveBoxesOpeners.boxOpeners[appHiveAdapter]?.call(
            encryptionCipher,
            path,
            prefix,
            suffix,
          );

          if (result == null) {
            throw Exception(
              'Box opener for $appHiveAdapter not supported.',
            );
          }

          result.fold(
            (Failure failure) {
              throw Exception(
                'Box opener for $appHiveAdapter returned null.',
              );
            },
            (Box<dynamic> box) {
              openedBoxes[boxName] = box;
            },
          );
        } catch (exception) {
          errorMessages.add(
            'Error opening box for ${appHiveAdapter.boxName}: $exception',
          );
        }
      },
    ).toList();

    await Future.wait(
      futures,
    );

    if (errorMessages.isNotEmpty) {
      var combinedErrorMessage = errorMessages.join(
        '\n',
      );

      AppLogUtils.errorLog(
        message: combinedErrorMessage,
      );
    }

    return openedBoxes;
  }

  static Future<void> closeBox({
    required AppHiveAdapterEnum appHiveAdapter,
    HiveAesCipher? encryptionCipher,
    String path = '',
    String prefix = '',
    String suffix = '',
  }) async {
    try {
      late final Box boxToClose;

      final result = await AppHiveBoxesOpeners.boxOpeners[appHiveAdapter]?.call(
        encryptionCipher,
        path,
        prefix,
        suffix,
      );

      if (result == null) {
        throw Exception(
          'Box opener for $appHiveAdapter not supported.',
        );
      }

      result.fold(
        (Failure failure) {
          throw Exception(
            'Box opener for $appHiveAdapter returned null.',
          );
        },
        (Box<dynamic> box) {
          boxToClose = box;
        },
      );

      final isOpen = boxToClose.isOpen;

      if (isOpen) {
        await boxToClose.close();
      }
    } catch (exception) {
      throw Exception(
        'Error closing box for ${appHiveAdapter.boxName}: $exception',
      );
    }
  }

  static Future<void> closeBoxes({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    HiveAesCipher? encryptionCipher,
    String path = '',
    String prefix = '',
    String suffix = '',
  }) async {
    if (appHiveAdapters.isEmpty) {
      return;
    }

    final errorMessages = <String>[];

    final futures = appHiveAdapters.map(
      (appHiveAdapter) async {
        try {
          final boxName = getBoxName(
            prefix: prefix,
            name: appHiveAdapter.boxName,
            suffix: suffix,
          );

          final result = await closeBox(
            appHiveAdapter: appHiveAdapter,
            encryptionCipher: encryptionCipher,
            path: path,
            prefix: prefix,
            suffix: suffix,
          );
        } catch (exception) {
          errorMessages.add(
            'Error closing box for ${appHiveAdapter.boxName}: $exception',
          );
        }
      },
    ).toList();

    await Future.wait(
      futures,
    );

    if (errorMessages.isNotEmpty) {
      var combinedErrorMessage = errorMessages.join(
        '\n',
      );

      AppLogUtils.errorLog(
        message: combinedErrorMessage,
      );
    }
  }

  static Future<void> clearBoxes({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    HiveAesCipher? encryptionCipher,
    String path = '',
    String prefix = '',
    String suffix = '',
  }) async {
    if (appHiveAdapters.isEmpty) {
      return;
    }

    final errorMessages = <String>[];

    final futures = appHiveAdapters.map(
      (appHiveAdapter) async {
        try {
          final boxName = getBoxName(
            prefix: prefix,
            name: appHiveAdapter.boxName,
            suffix: suffix,
          );

          // Open the box with the appropriate parameters
          final box = await Hive.openBox(
            boxName,
            encryptionCipher: encryptionCipher,
            path: path,
          );

          // Clear the content of the box
          await box.clear();

          // Optionally, you can close the box after clearing
          await box.close();
        } catch (exception) {
          errorMessages.add(
            'Error clearing box for ${appHiveAdapter.boxName}: $exception',
          );
        }
      },
    ).toList();

    await Future.wait(
      futures,
    );

    if (errorMessages.isNotEmpty) {
      var combinedErrorMessage = errorMessages.join(
        '\n',
      );

      AppLogUtils.errorLog(
        message: combinedErrorMessage,
      );
    }
  }
}
