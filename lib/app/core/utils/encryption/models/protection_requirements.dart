import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

class ProtectionRequirements {
  final Uint8List keyBytes;
  final Uint8List? ivBytes;
  final File inputFile;
  final File outputFile;
  final bool isIdenticalPath;
  final int inputLength;
  final Stream<List<int>> inputStream;
  final IOSink outputSink;

  ProtectionRequirements({
    required this.keyBytes,
    required this.ivBytes,
    required this.inputFile,
    required this.outputFile,
    required this.isIdenticalPath,
    required this.inputLength,
    required this.inputStream,
    required this.outputSink,
  });
}
