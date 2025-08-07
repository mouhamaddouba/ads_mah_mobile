import 'dart:convert';
import 'dart:io';

import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:encrypt/encrypt.dart';
import 'package:pointycastle/export.dart';

class AppEncryptionUtils {
  static String encryptString({
    required String key,
    required String iv,
    required String value,
  }) {
    final encryptor = Encrypter(
      AES(
        Key.fromUtf8(
          key,
        ),
        mode: AESMode.cbc,
      ),
    );

    final encrypted = encryptor.encrypt(
      value,
      iv: IV.fromUtf8(
        iv,
      ),
    );

    return encrypted.base64;
  }

  static String decryptString({
    required String key,
    required String iv,
    required String encryptedValue,
  }) {
    final encryptor = Encrypter(
      AES(
        Key.fromUtf8(
          key,
        ),
        mode: AESMode.cbc,
      ),
    );

    final decrypted = encryptor.decrypt64(
      encryptedValue,
      iv: IV.fromUtf8(
        iv,
      ),
    );

    return decrypted;
  }

  static Future<void> encryptFile({
    required String key,
    required String iv,
    required String inputFilePath,
    required String outputFilePath,
  }) async {
    final keyBytes = base64.decode(
      key,
    );
    final ivBytes = base64.decode(
      iv,
    );

    final keyObject = KeyParameter(
      keyBytes,
    );
    final ivObject = ParametersWithIV(
      keyObject,
      ivBytes,
    );

    final inputFile = File(
      inputFilePath,
    );

    final fileBytes = await inputFile.readAsBytes();

    final cipher = PaddedBlockCipherImpl(
      PKCS7Padding(),
      CBCBlockCipher(
        AESEngine(),
      ),
    )..init(
        true, // true for encryption
        PaddedBlockCipherParameters<CipherParameters, CipherParameters>(
          ivObject,
          null,
        ),
      );

    final encryptedBytes = cipher.process(
      fileBytes,
    );

    if (inputFilePath == outputFilePath) {
      await AppFileUtils.deleteFile(
        inputFilePath,
      );
    }

    final encryptedFile = File(
      outputFilePath,
    );

    await encryptedFile.writeAsBytes(
      encryptedBytes,
    );
  }

  static Future<void> decryptFile({
    required String key,
    required String iv,
    required String inputFilePath,
    required String outputFilePath,
  }) async {
    final keyBytes = base64.decode(
      key,
    );
    final ivBytes = base64.decode(
      iv,
    );

    final keyObject = KeyParameter(
      keyBytes,
    );
    final ivObject = ParametersWithIV(
      keyObject,
      ivBytes,
    );

    final inputFile = File(
      inputFilePath,
    );

    final encryptedBytes = await inputFile.readAsBytes();

    final cipher = PaddedBlockCipherImpl(
      PKCS7Padding(),
      CBCBlockCipher(
        AESEngine(),
      ),
    )..init(
        false,
        PaddedBlockCipherParameters<CipherParameters, CipherParameters>(
          ivObject,
          null,
        ),
      );

    final decryptedBytes = cipher.process(
      encryptedBytes,
    );

    final decryptedDirectoryPath = AppFileUtils.getDecryptedDirectoryPath();
    await AppFileUtils.createDirectory(
      decryptedDirectoryPath,
    );

    final decryptedFile = File(
      outputFilePath,
    );

    await decryptedFile.writeAsBytes(
      decryptedBytes,
    );
  }
}
