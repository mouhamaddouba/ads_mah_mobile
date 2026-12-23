import 'package:flutter/widgets.dart';

/// Strings of the redesigned search tab, filter sheet, my ads, favorites and boosts that the
/// ARB files do not have yet.
///
/// Should move to lib/l10n/app_ar.arb and app_en.arb (AppLocalizations) when the ARB files are regenerated.
class SearchTexts {
  final bool _ar;

  const SearchTexts._(this._ar);

  factory SearchTexts.of(BuildContext context) => SearchTexts._(Localizations.localeOf(context).languageCode != 'en');

  String _t(String ar, String en) => _ar ? ar : en;

  ///region Search
  String get search => _t('ابحث', 'Search');

  String get searchHint => _t('سيارة، شقة، آيفون…', 'Car, apartment, iPhone…');

  String get results => _t('نتيجة', 'results');

  String get searching => _t('نبحث لك…', 'Searching…');

  String get filter => _t('تصفية', 'Filter');

  String get sort => _t('الترتيب', 'Sort');

  String get sortTitle => _t('رتّب النتائج حسب', 'Sort results by');

  String get noResultsTitle => _t('لا شيء يطابق بحثك بعد', 'Nothing matches yet');

  String get noResultsMessage => _t('جرّب كلمات أخرى أو خفّف شروط التصفية.', 'Try other words or loosen the filters.');

  String get clearFilters => _t('مسح التصفية', 'Clear filters');

  String showing(int shown, int total) => _t('عرض $shown من $total', 'Showing $shown of $total');

  String get from => _t('من', 'From');

  String get to => _t('إلى', 'To');

  String get anyPrice => _t('أي سعر', 'Any price');

  String get showResults => _t('عرض النتائج', 'Show results');

  String get location => _t('الموقع', 'Location');

  String get categoryAndSpecs => _t('الصنف والمواصفات', 'Category and details');

  String get resetAll => _t('مسح الكل', 'Reset');

  ///endregion Search

  ///region My ads
  String get myAdsSubtitle => _t('كل ما نشرته في مكان واحد', 'Everything you published, in one place');

  String get select => _t('تحديد', 'Select');

  String get done => _t('تم', 'Done');

  String selected(int count) => _t('$count محدد', '$count selected');

  String get selectAll => _t('تحديد الكل', 'Select all');

  String get pause => _t('إيقاف', 'Pause');

  String get resume => _t('استئناف', 'Resume');

  String get noActiveAdsTitle => _t('لا إعلانات نشطة', 'No active ads');

  String get noActiveAdsMessage => _t('انشر إعلانك الأول، يأخذ دقيقة واحدة فقط.', 'Publish your first ad, it takes a minute.');

  String get noEndedAdsTitle => _t('لا إعلانات منتهية', 'No ended ads');

  String get noEndedAdsMessage => _t('الإعلانات التي تنتهي مدتها ستظهر هنا.', 'Ads that run out will show up here.');

  ///endregion My ads

  ///region Favorites
  String get favorites => _t('المفضلة', 'Favorites');

  String get savedAds => _t('إعلانات محفوظة', 'Saved ads');

  String get following => _t('أتابعهم', 'Following');

  String get noSavedTitle => _t('لم تحفظ شيئاً بعد', 'Nothing saved yet');

  String get noSavedMessage => _t('اضغط على القلب في أي إعلان ليبقى هنا بانتظارك.', 'Tap the heart on any ad and it will wait for you here.');

  String get noFollowingTitle => _t('لا تتابع أحداً بعد', 'Not following anyone yet');

  String get noFollowingMessage => _t('تابع البائعين لترى إعلاناتهم الجديدة أولاً.', 'Follow sellers to see their new ads first.');

  String get browseAds => _t('تصفّح الإعلانات', 'Browse ads');

  String get guestFavoritesTitle => _t('احفظ ما يعجبك', 'Save what you like');

  String get guestFavoritesMessage => _t('سجّل دخولك لتحفظ الإعلانات وتتابع البائعين.', 'Sign in to save ads and follow sellers.');

  String get signIn => _t('تسجيل الدخول', 'Sign in');

  ///endregion Favorites

  ///region Boosts
  String get boostTitle => _t('ميّز إعلانك', 'Boost your ad');

  String get boostSubtitle => _t('اختر طريقة الظهور التي تناسبك', 'Choose how your ad should stand out');

  String get total => _t('المجموع', 'Total');

  String get pay => _t('تأكيد التمييز', 'Confirm boost');

  String days(int count) => _t('$count أيام', '$count days');

  String get recommended => _t('موصى به', 'Recommended');

  String get active => _t('مفعّل', 'Active');

  ///endregion Boosts
}
