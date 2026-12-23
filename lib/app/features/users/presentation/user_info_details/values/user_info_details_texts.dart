import 'package:flutter/widgets.dart';

/// Strings of the redesigned seller profile that the ARB files do not have yet.
///
/// Should move to lib/l10n/app_ar.arb and app_en.arb (AppLocalizations) when the ARB files are regenerated.
class UserInfoDetailsTexts {
  final bool _ar;

  const UserInfoDetailsTexts._(this._ar);

  factory UserInfoDetailsTexts.of(BuildContext context) => UserInfoDetailsTexts._(Localizations.localeOf(context).languageCode != 'en');

  String _t(String ar, String en) => _ar ? ar : en;

  String get ads => _t('إعلانات', 'Ads');

  String get rating => _t('التقييم', 'Rating');

  String get followers => _t('متابعون', 'Followers');

  String get searchHint => _t('ابحث في إعلاناته', 'Search these ads');

  String get newest => _t('الأحدث', 'Newest');

  String get cheapest => _t('الأرخص', 'Cheapest');

  String get priciest => _t('الأغلى', 'Priciest');

  String get noAds => _t('لا توجد إعلانات منشورة بعد', 'No published ads yet');

  String get noMatches => _t('لا نتائج مطابقة', 'No matching ads');
}
