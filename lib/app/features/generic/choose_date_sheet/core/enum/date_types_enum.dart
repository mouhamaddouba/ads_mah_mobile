enum AppDatesEnum {
  today(
    key: 'Today',
  ),
  week(
    key: 'Week',
  ),
  month(
    key: 'Month',
  ),
  custom(
    key: 'Custom',
  ),
  ;

  final String key;

  const AppDatesEnum({
    required this.key,
  });
}
