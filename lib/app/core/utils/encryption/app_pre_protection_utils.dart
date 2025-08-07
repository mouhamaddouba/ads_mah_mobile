import 'dart:io';

import 'package:path/path.dart' as path_helper;

import '../../values/constants/app_constants.dart';
import 'app_cipher_utils.dart';
import 'models/protection_requirements.dart';

class AppPreProtectionUtils {
  static Future<ProtectionRequirements> prepareProtectionRequirements({
    required String key,
    required String? iv,
    required String inputFilePath,
    required String outputFilePath,
  }) async {
    final keyBytes = AppCipherUtils.decodeBase64(
      key,
    );

    final ivBytes = iv != null
        ? AppCipherUtils.decodeBase64(
            iv,
          )
        : null;

    AppCipherUtils.validateKeyLength(
      keyBytes,
    );

    final inputFile = File(
      inputFilePath,
    );
    final isInputFileExist = await inputFile.exists();
    if (!isInputFileExist) {
      throw FileSystemException(
        'Input file does not exist',
        inputFilePath,
      );
    }

    final isIdenticalPath = inputFilePath == outputFilePath;
    if (isIdenticalPath) {
      final outputDirectoryPath = path_helper.dirname(
        inputFilePath,
      );
      final outputFileName = path_helper.basename(
        inputFilePath,
      );
      outputFilePath = path_helper.join(
        outputDirectoryPath,
        '$outputFileName.${AppConstants.tempToken}',
      );
    }

    final outputFile = File(
      outputFilePath,
    );
    await outputFile.create(
      recursive: true,
    );

    final inputLength = await inputFile.length();

    final inputStream = inputFile.openRead();
    final outputSink = outputFile.openWrite();

    return ProtectionRequirements(
      keyBytes: keyBytes,
      ivBytes: ivBytes,
      inputFile: inputFile,
      outputFile: outputFile,
      isIdenticalPath: isIdenticalPath,
      inputLength: inputLength,
      inputStream: inputStream,
      outputSink: outputSink,
    );
  }
}
