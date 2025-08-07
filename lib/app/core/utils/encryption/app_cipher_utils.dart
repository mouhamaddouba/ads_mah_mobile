import 'dart:convert';
import 'dart:typed_data';

import 'package:pointycastle/export.dart';

class AppCipherUtils {
  static PaddedBlockCipher initCipher({
    required Uint8List keyBytes,
    required Uint8List ivBytes,
    required bool isEncryption,
  }) {
    final blockCipher = CBCBlockCipher(
      AESEngine(),
    );

    final paddingCipher = PaddedBlockCipherImpl(
      PKCS7Padding(),
      blockCipher,
    );

    final paddedParams = PaddedBlockCipherParameters(
      ParametersWithIV(
        KeyParameter(
          keyBytes,
        ),
        ivBytes,
      ),
      null,
    );

    paddingCipher.init(
      isEncryption,
      paddedParams,
    );

    return paddingCipher;
  }

  static Uint8List processBlocks({
    required PaddedBlockCipher cipher,
    required Uint8List input,
  }) {
    final output = Uint8List(
      input.length,
    );

    for (var i = 0; i < input.length; i += cipher.blockSize) {
      cipher.processBlock(
        input,
        i,
        output,
        i,
      );
    }

    return output;
  }

  static Uint8List finalizeProcessing({
    required PaddedBlockCipher cipher,
    required Uint8List buffer,
  }) {
    return cipher.process(
      buffer,
    );
  }

  static Uint8List decodeBase64(
    String base64String,
  ) {
    return base64.decode(
      base64String,
    );
  }

  static void validateKeyLength(
    Uint8List keyBytes,
  ) {
    if (keyBytes.length != 16 && keyBytes.length != 24 && keyBytes.length != 32) {
      throw ArgumentError(
        'Invalid key length: ${keyBytes.length}',
      );
    }
  }
}
