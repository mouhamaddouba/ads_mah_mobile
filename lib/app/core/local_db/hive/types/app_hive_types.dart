import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:hive/hive.dart';

typedef AppHiveBoxOpener = Future<Either<Failure, Box<dynamic>>> Function(
  HiveAesCipher? encryptionCipher,
  String path,
  String prefix,
  String suffix,
);

typedef AppHiveLazyBoxOpener = Future<Either<Failure, LazyBox<dynamic>>> Function(
  HiveAesCipher? encryptionCipher,
  String path,
  String prefix,
  String suffix,
);
