import 'package:collection/collection.dart';

enum AuthInfoWorkTypeEnum {
  owner(
    key: 'owner',
  ),
  investor(
    key: 'investor',
  ),
  ;

  final String key;

  const AuthInfoWorkTypeEnum({
    required this.key,
  });

  factory AuthInfoWorkTypeEnum.fromKey({
    required String key,
  }) =>
      AuthInfoWorkTypeEnum.values.firstWhereOrNull(
        (element) => element.key == key,
      ) ??
      AuthInfoWorkTypeEnum.owner;
}
