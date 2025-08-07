extension DurationExtension on Duration? {
  String get formattedTimeString {
    String twoDigits(
      int number,
    ) =>
        number.toString().padLeft(
              2,
              '0',
            );

    final duration = this ?? const Duration();

    int hours = duration.inHours;

    int minutes = duration.inMinutes.remainder(
      60,
    );

    int seconds = duration.inSeconds.remainder(
      60,
    );

    final hoursTwoDigits = twoDigits(
      hours,
    );

    final minutesTwoDigits = twoDigits(
      minutes,
    );

    final secondsTwoDigits = twoDigits(
      seconds,
    );

    var result = '';

    if (hours != 0) {
      result += '$hoursTwoDigits:';
    }

    result += '$minutesTwoDigits:$secondsTwoDigits';

    return result;
  }
}
