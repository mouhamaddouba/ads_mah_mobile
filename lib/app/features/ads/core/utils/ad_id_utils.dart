import 'dart:math';

final class AdIdUtils {
  const AdIdUtils._();

  static String generateRandomAdEndValueSetId() {
    final length = 8;

    final upper = List.generate(
      26,
      (
        int index,
      ) {
        return String.fromCharCode(
          65 + index,
        );
      },
    ).join();

    final lower = List.generate(
      26,
      (
        int index,
      ) {
        return String.fromCharCode(
          97 + index,
        );
      },
    ).join();

    final digits = List.generate(
      10,
      (
        int index,
      ) {
        return index.toString();
      },
    ).join();

    final alphabet = upper + lower + digits;

    final id = List.generate(
      length,
      (
        int index,
      ) {
        final rand = Random().nextInt(
          alphabet.length,
        );

        return alphabet[rand];
      },
    ).join();

    return id;
  }
}