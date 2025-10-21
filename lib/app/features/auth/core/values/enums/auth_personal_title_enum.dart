enum AuthPersonalTitleEnum {
  mister(
    key: 'mr',
  ),
  misses(
    key: 'ms',
  ),
  ;

  final String key;

  const AuthPersonalTitleEnum({
    required this.key,
  });
}