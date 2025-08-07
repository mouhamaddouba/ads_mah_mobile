import 'dart:async';
import 'dart:typed_data';

import 'app_cipher_utils.dart';

class EncryptionStreamTransformation extends StreamTransformerBase<List<int>, List<int>> {
  final Uint8List keyBytes;
  final Uint8List ivBytes;
  final bool isEncryption;
  final int bufferSize;

  EncryptionStreamTransformation({
    required this.keyBytes,
    required this.ivBytes,
    required this.isEncryption,
    this.bufferSize = 16 * 1024 * 10,
  });

  @override
  Stream<List<int>> bind(
    Stream<List<int>> inputStream,
  ) async* {
    final cipher = AppCipherUtils.initCipher(
      keyBytes: keyBytes,
      ivBytes: ivBytes,
      isEncryption: isEncryption,
    );

    var buffer = Uint8List(0);

    await for (final chunk in inputStream) {
      buffer = Uint8List.fromList(
        [
          ...buffer,
          ...chunk,
        ],
      );

      while (buffer.length >= bufferSize) {
        final input = buffer.sublist(
          0,
          bufferSize,
        );

        final output = AppCipherUtils.processBlocks(
          cipher: cipher,
          input: input,
        );

        yield output;

        buffer = buffer.sublist(
          bufferSize,
        );
      }
    }

    if (buffer.isNotEmpty) {
      final output = AppCipherUtils.finalizeProcessing(
        cipher: cipher,
        buffer: buffer,
      );

      yield output;
    }
  }
}
