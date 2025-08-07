enum AppDaysEnum {
  saturday(
    key: 'Saturday',
  ),
  sunday(
    key: 'Sunday',
  ),
  monday(
    key: 'Monday',
  ),
  tuesday(
    key: 'Tuesday',
  ),
  wednesday(
    key: 'Wednesday',
  ),
  thursday(
    key: 'Thursday',
  ),
  friday(
    key: 'Friday',
  );

  final String key;

  const AppDaysEnum({
    required this.key,
  });
}
