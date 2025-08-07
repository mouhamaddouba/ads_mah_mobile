import 'package:collection/collection.dart';

import '../app_assets.dart';

enum AppCountryCodeEnum {
  syria(
    code: '+963',
    flag: '🇸🇾',
    iconPath: AppAssets.syriaFlag,
  ),
  lebanon(
    code: '+961',
    flag: '🇱🇧',
    iconPath: AppAssets.lebanonFlag,
  ),
  ;

  final String code;
  final String flag;
  final String iconPath;

  const AppCountryCodeEnum({
    required this.code,
    required this.flag,
    required this.iconPath,
  });

  factory AppCountryCodeEnum.fromCode({
    required String code,
  }) =>
      AppCountryCodeEnum.values.firstWhereOrNull(
        (element) => element.code == code,
      ) ??
      AppCountryCodeEnum.syria;

  String get toText => code;
}
