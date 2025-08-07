import 'dart:io';

import 'package:dio/dio.dart';

import 'enums/app_status_code_enums.dart';

abstract class AppDioUtils {
  static Future<Response<dynamic>> downloadWithChunks({
    required Dio dio,
    required String url,
    required String pathToSave,
    int? maxChunkCount,
    Options? options,
    required CancelToken cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    const firstChunkSize = 102;
    maxChunkCount ??= 5; // TODO: Will changed according to totalLength

    int totalLength = 0;
    var downloadedTempChunksBytes = 0;
    final chunksProgresses = List<int>.filled(
      maxChunkCount + 1, // Extra One for first chunk
      0,
    );

    void Function(int count, int total) createTotalProgressCallback({
      required int no,
    }) {
      return (
        int count,
        int total,
      ) {
        chunksProgresses[no] = count;

        if (onReceiveProgress != null && totalLength != 0) {
          onReceiveProgress(
            chunksProgresses.reduce(
                  (a, b) => a + b,
                ) +
                downloadedTempChunksBytes,
            totalLength,
          );
        }
      };
    }

    String chunkPath({
      required int no,
    }) =>
        '${pathToSave}_temp_$no';

    Future<Response> downloadChunk({
      required String url,
      required int startByte,
      required int endByte,
      required int no,
      required int progress,
      FileMode? fileMode,
      Options? options,
      required CancelToken cancelToken,
    }) async {
      chunksProgresses[no] = progress;

      --endByte;

      final rangeHeader = 'bytes=$startByte-$endByte';

      final headers = <String, dynamic>{};
      headers.addAll(
        options?.headers ?? {},
      );
      headers.addAll(
        {
          'range': rangeHeader,
        },
      );

      final requestOptions = Options(
        receiveTimeout: options?.receiveTimeout ??
            const Duration(
              minutes: 30,
            ),
        headers: headers,
        responseType: options?.responseType ?? ResponseType.stream,
      );

      final response = await dio.get<ResponseBody>(
        url,
        onReceiveProgress: createTotalProgressCallback(
          no: no,
        ),
        options: requestOptions,
        cancelToken: cancelToken,
      );

      final isSuccess = AppStatusCodeEnum.isSuccess(
        code: response.statusCode ?? AppStatusCodeEnum.internalServerError.code,
      );

      if (isSuccess && response.data != null) {
        final chunkPathToSave = chunkPath(
          no: no,
        );

        final chunkFile = await File(
          chunkPathToSave,
        ).create(
          recursive: true,
        );

        final ioSink = chunkFile.openWrite(
          mode: fileMode ?? FileMode.append,
        );

        await ioSink.addStream(
          response.data!.stream,
        );

        await ioSink.close();
      }

      return response;

      // return dio.download(
      //   url,
      //   chunkPathToSave,
      //   onReceiveProgress: createTotalProgressCallback(
      //     no: no,
      //   ),
      //   options: options,
      //   cancelToken: cancelToken,
      //   deleteOnError: false,
      // );
    }

    Future mergeTempFiles({
      required int chunksCount,
    }) async {
      final firstChunkPath = chunkPath(
        no: 0,
      );

      final firstChunkFile = File(
        firstChunkPath,
      );

      final ioSink = firstChunkFile.openWrite(
        mode: FileMode.writeOnlyAppend,
      );

      for (var index = 1; index <= chunksCount; ++index) {
        final remainingChunkPath = chunkPath(
          no: index,
        );

        final chunkFile = File(
          remainingChunkPath,
        );

        final isChunkExist = await chunkFile.exists();

        if (isChunkExist) {
          await ioSink.addStream(
            chunkFile.openRead(),
          );

          await chunkFile.delete();
        }
      }

      await ioSink.close();

      await firstChunkFile.rename(
        pathToSave,
      );
    }

    final response = await downloadChunk(
      url: url,
      startByte: 0,
      endByte: firstChunkSize,
      no: 0,
      progress: 0,
      fileMode: FileMode.write,
      options: options,
      cancelToken: cancelToken,
    );

    if (response.statusCode == 206) {
      totalLength = int.parse(
        response.headers
            .value(
              HttpHeaders.contentRangeHeader,
            )!
            .split(
              '/',
            )
            .last,
      );

      final firstChunkLength = int.parse(
        response.headers.value(
          Headers.contentLengthHeader,
        )!,
      );

      var chunksCount = maxChunkCount;

      final reserved = totalLength - firstChunkLength;
      final chunkSize = (reserved / chunksCount).ceil();

      if (reserved > 0) {
        final chunksDownloadFutures = <Future>[];

        for (var index = 1; index <= chunksCount; ++index) {
          final chunkNo = index;
          final startChunkByte = firstChunkSize + ((chunkNo - 1) * chunkSize);

          final isLastChunk = index == chunksCount;
          final endChunkByte = isLastChunk ? totalLength : startChunkByte + chunkSize;

          final currentChunkPath = chunkPath(
            no: chunkNo,
          );

          final currentChunkFile = File(
            currentChunkPath,
          );

          final isCurrentChunkFileExist = await currentChunkFile.exists();
          final currentChunkFileLength = isCurrentChunkFileExist ? await currentChunkFile.length() : 0;
          final chunkFileLength = endChunkByte - startChunkByte;
          final isCurrentChunkDownloaded = currentChunkFileLength == chunkFileLength;

          if (isCurrentChunkFileExist || isCurrentChunkDownloaded) {
            downloadedTempChunksBytes += currentChunkFileLength;
          }

          if (isCurrentChunkDownloaded) {
            // chunksProgresses.add(
            //   currentChunkFileLength,
            // );

            continue;
          }

          final startByte = isCurrentChunkFileExist ? startChunkByte + currentChunkFileLength : startChunkByte;

          chunksDownloadFutures.add(
            downloadChunk(
              url: url,
              startByte: startByte,
              endByte: endChunkByte,
              no: chunkNo,
              progress: 0,
              options: options,
              cancelToken: cancelToken,
              // progress: currentChunkFileLength,
            ),
          );
        }

        await Future.wait(
          chunksDownloadFutures,
        );
      }

      await mergeTempFiles(
        chunksCount: chunksCount,
      );
    }

    return response;
  }
}
