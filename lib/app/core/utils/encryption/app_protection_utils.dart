import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

import 'app_pre_protection_utils.dart';
import 'encryption_stream_transformation.dart';

class AppProtectionUtils {
  static String processString({
    required String key,
    required String iv,
    required String value,
    required bool isEncryption,
  }) {
    final encryptor = encrypt.Encrypter(
      encrypt.AES(
        encrypt.Key.fromUtf8(
          key,
        ),
        mode: encrypt.AESMode.cbc,
        padding: 'PKCS7',
      ),
    );

    if (isEncryption) {
      return encryptor
          .encrypt(
            value,
            iv: encrypt.IV.fromUtf8(
              iv,
            ),
          )
          .base64;
    }

    return encryptor.decrypt64(
      value,
      iv: encrypt.IV.fromUtf8(
        iv,
      ),
    );
  }

  static Future<void> process({
    required String key,
    required String iv,
    required String inputFilePath,
    required String outputFilePath,
    required bool isEncryption,
  }) async {
    final protectionRequirements = await AppPreProtectionUtils.prepareProtectionRequirements(
      key: key,
      iv: iv,
      inputFilePath: inputFilePath,
      outputFilePath: outputFilePath,
    );

    final inputStream = protectionRequirements.inputFile.openRead();
    final outputSink = protectionRequirements.outputFile.openWrite();

    await inputStream
        .transform(
          EncryptionStreamTransformation(
            keyBytes: protectionRequirements.keyBytes,
            ivBytes: protectionRequirements.ivBytes!,
            isEncryption: isEncryption,
          ),
        )
        .pipe(
          outputSink,
        );

    await outputSink.flush();
    await outputSink.close();

    if (protectionRequirements.isIdenticalPath) {
      await AppFileUtils.deleteFile(
        inputFilePath,
      );
      await protectionRequirements.outputFile.rename(
        inputFilePath,
      );
    }
  }
}
