import 'package:collection/collection.dart';

enum LanguagesEnum {
  arabic(
    languageCode: 'ar',
    countryCode: 'SA',
    locale: 'ar_SA',
  ),
  english(
    languageCode: 'en',
    countryCode: 'US',
    locale: 'en_US',
  ),
  none(
    languageCode: '',
    countryCode: '',
    locale: '',
  ),
  ;

  final String languageCode;
  final String countryCode;
  final String locale;

  const LanguagesEnum({
    required this.languageCode,
    required this.countryCode,
    required this.locale,
  });

  factory LanguagesEnum.fromCode({
    required String languageCode,
  }) =>
      LanguagesEnum.values.firstWhereOrNull(
        (element) => element.languageCode == languageCode,
      ) ??
      LanguagesEnum.none;
}
