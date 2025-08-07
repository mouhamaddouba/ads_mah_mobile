enum DateTimeEnum {
  date(
    pickMode: 'date',
  ),
  time(
    pickMode: 'time',
  ),
  ;

  final String pickMode;

  const DateTimeEnum({
    required this.pickMode,
  });
}
