import 'dart:convert';

import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:path/path.dart' as path_helper;

import '../../domain/entities/media.dart';

abstract class MediasUtils {
  static String getProgressMessage({
    required String title,
    required String fileName,
    required int sent,
    required int total,
  }) {
    final sentString = sent.humanReadableSize(
      2,
    );

    final totalString = total.humanReadableSize(
      2,
    );

    var message = title;
    message += '\n';
    message += '\n';

    message += fileName;
    message += '\n';
    message += '\n';

    // message += '$sentString / $totalString';

    message += sentString;
    message += '\n';
    message += '--------------';
    message += '\n';
    message += totalString;

    return message.trim();
  }

  static double getProgress({
    required int sent,
    required int total,
  }) =>
      (sent / total) * 100;

  static bool isDoneProgress({
    required int sent,
    required int total,
  }) =>
      getProgress(
        sent: sent,
        total: total,
      ) ==
      100.0;

  static String getDownloadProgressMessage({
    String? fileName,
    required int sent,
    required int total,
  }) {
    if (total == 0) {
      return 'unknown size';
    }

    final progress = getProgress(
      sent: sent,
      total: total,
    );

    final progressString = progress.toStringAsFixed(
      1,
    );

    final sentString = sent.humanReadableSize(
      2,
    );

    final totalString = total.humanReadableSize(
      2,
    );

    var message = '';

    if (fileName != null) {
      message += fileName;
      message += '<br>';
    }

    message += sentString;
    message += ' / ';
    message += totalString;
    message += ' ($progressString%)';

    return message;
  }

  static String getFullUrlPath({
    required Media media,
    String Function(
      String text,
    )? replaceFunction,
  }) =>
      replaceFunction != null
          ? replaceFunction(
              media.fullUrl,
            )
          : media.fullUrl;

  static String getPathToSave({
    required String directoryPath,
    required String fullUrlPath,
  }) =>
      path_helper
          .join(
            directoryPath,
            fullUrlPath,
          )
          .toDownloadablePathUrl;

  static Future<void> storeMediaPath({
    required String mediaId,
    required String path,
  }) async {
    final pathsMap = getMediasPathsMap();

    pathsMap[mediaId] = path;

    await storeMediasPathsMap(
      pathsMap: pathsMap,
    );
  }

  static Future<List<String>> getMediasPaths({
    required List<String> mediasIds,
  }) async {
    final mediasPaths = <String>[];

    for (var mediaId in mediasIds) {
      final mediaPath = await getMediaPath(
        mediaId: mediaId,
      );

      if (mediaPath == null) {
        continue;
      }

      mediasPaths.add(
        mediaPath,
      );
    }

    return mediasPaths;
  }

  static Future<String?> getMediaPath({
    required String mediaId,
  }) async {
    final pathsMap = getMediasPathsMap();

    return pathsMap[mediaId] as String?;
  }

  static Future<void> deleteMediasPaths({
    required List<String> mediasIds,
  }) async {
    if (mediasIds.isEmpty) {
      return;
    }

    final pathsMap = getMediasPathsMap();

    pathsMap.removeWhere(
      (key, value) {
        final deleteCondition = mediasIds.contains(
          key,
        );

        return deleteCondition;
      },
    );

    await storeMediasPathsMap(
      pathsMap: pathsMap,
    );
  }

  static Map<String, dynamic> getMediasPathsMap() {
    final appStorage = AppStorage.getInstance();

    final initialMap = <String, dynamic>{};

    final pathsMapString = appStorage.read(
      key: AppStorageKeys.mediasPaths,
      defaultValue: jsonEncode(
        initialMap,
      ),
    );

    final pathsMap = jsonDecode(
      pathsMapString,
    ) as Map<String, dynamic>;

    return pathsMap;
  }

  static Future<void> storeMediasPathsMap({
    required Map<String, dynamic> pathsMap,
  }) async {
    final appStorage = AppStorage.getInstance();

    await appStorage.write(
      key: AppStorageKeys.mediasPaths,
      value: jsonEncode(
        pathsMap,
      ),
    );
  }
}
