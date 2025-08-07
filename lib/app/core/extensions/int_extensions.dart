extension IntExtension on int {
  String get formatSecondsToMinutesAndSeconds {
    final minutes = this ~/ 60;
    final seconds = (((this / 60) - minutes) * 60).toInt();

    // Format minutes and seconds with leading zeros if needed
    final formattedMinutes = minutes < 10 ? '0$minutes' : '$minutes';
    final formattedSeconds = seconds < 10 ? '0$seconds' : '$seconds';

    return '$formattedMinutes:$formattedSeconds';
  }

  String humanReadableSize([
    int decimalPlaces = 2,
  ]) {
    final units = <String>[
      'B',
      'KB',
      'MB',
      'GB',
      'TB',
    ];

    var unitIndex = 0;

    double sizeDouble = toDouble();

    while (sizeDouble > 1024.0 && unitIndex < units.length - 1) {
      sizeDouble /= 1024.0;
      unitIndex++;
    }

    final formattedSize = sizeDouble.toStringAsFixed(
      decimalPlaces,
    );

    final unit = units[unitIndex];

    return '$formattedSize $unit';
  }
}
