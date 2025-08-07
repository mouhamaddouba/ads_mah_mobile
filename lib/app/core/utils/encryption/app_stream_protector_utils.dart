import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import '../media/app_file_utils.dart';
import 'app_cipher_utils.dart';
import 'app_pre_protection_utils.dart';

class AppStreamVideoProtector {
  static const bufferSize = 1024 * 2;

  static const ivSize = 16;

  static const metaDataSize = ivSize + 8;
  static const cipherBlockSize = 16;

  // Will adjust according to the file size
  static var minDamageSize = cipherBlockSize * 1024 * 100;
  static var maxDamageSize = cipherBlockSize * 1024 * 200;

  static Future<void> encrypt({
    required String key,
    required String inputFilePath,
    required String outputFilePath,
  }) async {
    final protectionRequirements = await AppPreProtectionUtils.prepareProtectionRequirements(
      key: key,
      iv: null,
      inputFilePath: inputFilePath,
      outputFilePath: outputFilePath,
    );

    final (ivBytes, damageOffset, damageSize) = generateMetadata(
      fileLength: protectionRequirements.inputLength,
    );

    await processContent(
      inputFile: protectionRequirements.inputFile,
      outputSink: protectionRequirements.outputSink,
      keyBytes: protectionRequirements.keyBytes,
      ivBytes: ivBytes,
      damageOffset: damageOffset,
      damageSize: damageSize,
      inputLength: protectionRequirements.inputLength,
      isEncryption: true,
    );

    await writeMetadata(
      sink: protectionRequirements.outputSink,
      ivBytes: ivBytes,
      damageOffset: damageOffset,
      damageSize: damageSize,
    );

    await protectionRequirements.outputSink.flush();
    await protectionRequirements.outputSink.close();

    if (protectionRequirements.isIdenticalPath) {
      await AppFileUtils.deleteFile(
        inputFilePath,
      );
      await protectionRequirements.outputFile.rename(
        inputFilePath,
      );
    }
  }

  static Future<void> decrypt({
    required String key,
    required String inputFilePath,
    required String outputFilePath,
  }) async {
    final protectionRequirements = await AppPreProtectionUtils.prepareProtectionRequirements(
      key: key,
      iv: null,
      inputFilePath: inputFilePath,
      outputFilePath: outputFilePath,
    );

    final (ivBytes, damageOffset, damageSize) = await readMetadata(
      filePath: protectionRequirements.inputFile.path,
      inputLength: protectionRequirements.inputLength,
    );

    await processContent(
      inputFile: protectionRequirements.inputFile,
      outputSink: protectionRequirements.outputSink,
      keyBytes: protectionRequirements.keyBytes,
      ivBytes: ivBytes,
      damageOffset: damageOffset,
      damageSize: damageSize,
      inputLength: protectionRequirements.inputLength,
      isEncryption: false,
    );

    await protectionRequirements.outputSink.flush();
    await protectionRequirements.outputSink.close();
  }

  static Future<void> processContent({
    required File inputFile,
    required IOSink outputSink,
    required Uint8List keyBytes,
    required Uint8List ivBytes,
    required int damageOffset,
    required int damageSize,
    required int inputLength,
    required bool isEncryption,
  }) async {
    await copyPart(
      inputStream: inputFile.openRead(
        0,
        damageOffset,
      ),
      outputSink: outputSink,
    );

    await processProtectedPart(
      inputStream: inputFile.openRead(
        damageOffset,
        damageOffset + damageSize,
      ),
      outputSink: outputSink,
      keyBytes: keyBytes,
      ivBytes: ivBytes,
      isEncryption: isEncryption,
    );

    await copyPart(
      inputStream: inputFile.openRead(
        damageOffset + damageSize,
        isEncryption ? inputLength : inputLength - metaDataSize,
      ),
      outputSink: outputSink,
    );
  }

  static Future<void> copyPart({
    required Stream<List<int>> inputStream,
    required IOSink outputSink,
  }) async {
    await for (final chunk in inputStream) {
      outputSink.add(
        chunk,
      );
    }
  }

  static Future<void> processProtectedPart({
    required Stream<List<int>> inputStream,
    required IOSink outputSink,
    required Uint8List keyBytes,
    required Uint8List ivBytes,
    required bool isEncryption,
  }) async {
    final cipher = AppCipherUtils.initCipher(
      keyBytes: keyBytes,
      ivBytes: ivBytes,
      isEncryption: isEncryption,
    );

    var bufferBytes = <int>[];

    await for (final chunk in inputStream) {
      bufferBytes.addAll(
        chunk,
      );
    }

    final buffer = Uint8List.fromList(
      bufferBytes,
    );

    if (!isEncryption) {
      applyChange(
        buffer: buffer,
      );
    }

    var processedBlock = AppCipherUtils.processBlocks(
      cipher: cipher,
      input: buffer,
    );

    if (isEncryption) {
      applyChange(
        buffer: processedBlock,
      );
    }

    outputSink.add(
      processedBlock,
    );
  }

  ///region IV

  static Uint8List generateIv() {
    final random = Random.secure();

    final generatedList = List<int>.generate(
      ivSize,
      (i) => random.nextInt(
        256,
      ),
    );

    return Uint8List.fromList(
      generatedList,
    );
  }

  ///endregion IV

  ///region Metadata

  static Future<(Uint8List, int, int)> readMetadata({
    required String filePath,
    required int inputLength,
  }) async {
    final metadataBytes = await AppFileUtils.readRange(
      filePath,
      inputLength - metaDataSize,
      metaDataSize,
    );

    final metadataBuffer = Uint8List.fromList(
      metadataBytes,
    );

    applyChange(
      buffer: metadataBuffer,
    );

    final ivBytes = metadataBuffer.sublist(
      0,
      ivSize,
    );

    final metaData = ByteData.view(
      metadataBuffer.buffer,
    );

    final damageOffset = metaData.getInt32(
      ivSize,
      Endian.little,
    );

    final damageSize = metaData.getInt32(
      ivSize + 4,
      Endian.little,
    );

    return (
      ivBytes,
      damageOffset,
      damageSize,
    );
  }

  static (Uint8List, int, int) generateMetadata({
    required int fileLength,
  }) {
    adjustDamageBoundaries(
      fileLength: fileLength,
    );

    final ivBytes = generateIv();

    final random = Random();

    final maxOffset = maxDamageSize ~/ cipherBlockSize * cipherBlockSize;
    final randomBlockNumber = random.nextInt(
      maxOffset ~/ cipherBlockSize,
    );
    final randomOffset = randomBlockNumber * cipherBlockSize;
    var offset = randomOffset;

    // Ensure the size is a multiple of the block size
    final randomBlockCount = random.nextInt(
      maxDamageSize ~/ cipherBlockSize - 1,
    );
    var size = (randomBlockCount + 1) * cipherBlockSize;

    return (
      ivBytes,
      0, // offset, // TODO: Discuss
      size,
    );
  }

  static void adjustDamageBoundaries({
    required int fileLength,
  }) {
    final maxPossibleDamageSize = fileLength - metaDataSize;

    if (maxPossibleDamageSize <= 0) {
      minDamageSize = 0;
      maxDamageSize = 0;

      return;
    }

    // For very small files, damage the entire file
    if (maxPossibleDamageSize <= cipherBlockSize * 4) {
      minDamageSize = maxPossibleDamageSize;
      maxDamageSize = maxPossibleDamageSize;
    } else {
      // For larger files, calculate damage sizes as before
      minDamageSize = max(
        cipherBlockSize,
        (fileLength * 0.01).toInt(),
      );
      minDamageSize = ((minDamageSize + cipherBlockSize - 1) ~/ cipherBlockSize) * cipherBlockSize;

      maxDamageSize = min(
        (fileLength * 0.05).toInt(),
        cipherBlockSize * 16,
      ); // Increased max blocks
      maxDamageSize = (maxDamageSize ~/ cipherBlockSize) * cipherBlockSize;

      maxDamageSize = max(
        maxDamageSize,
        minDamageSize + cipherBlockSize,
      );

      // Ensure damage sizes don't exceed maxPossibleDamageSize
      if (maxPossibleDamageSize < minDamageSize) {
        minDamageSize = maxPossibleDamageSize;
        maxDamageSize = maxPossibleDamageSize;
      } else if (maxPossibleDamageSize < maxDamageSize) {
        maxDamageSize = maxPossibleDamageSize;
      }
    }

    // Ensure both sizes are multiples of cipherBlockSize
    minDamageSize = (minDamageSize ~/ cipherBlockSize) * cipherBlockSize;
    maxDamageSize = (maxDamageSize ~/ cipherBlockSize) * cipherBlockSize;

    // If after adjustments, minDamageSize is 0, set both to cipherBlockSize
    if (minDamageSize == 0) {
      minDamageSize = cipherBlockSize;
      maxDamageSize = cipherBlockSize;
    }
  }

  static Future<void> writeMetadata({
    required IOSink sink,
    required Uint8List ivBytes,
    required int damageOffset,
    required int damageSize,
  }) async {
    final metaData = ByteData(
      metaDataSize,
    );

    for (int i = 0; i < ivSize; i++) {
      metaData.setUint8(
        i,
        ivBytes[i],
      );
    }

    metaData.setInt32(
      ivSize,
      damageOffset,
      Endian.little,
    );

    metaData.setInt32(
      ivSize + 4,
      damageSize,
      Endian.little,
    );

    final buffer = metaData.buffer.asUint8List();

    applyChange(
      buffer: buffer,
    );

    sink.add(
      buffer,
    );
  }

  ///endregion Metadata

  static void applyChange({
    required Uint8List buffer,
  }) {
    for (var i = 0; i < buffer.length; i++) {
      buffer[i] ^= 0xFF;
    }
  }
}
