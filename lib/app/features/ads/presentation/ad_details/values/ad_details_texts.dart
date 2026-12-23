import 'package:flutter/widgets.dart';

/// Strings of the redesigned ad details screen that the ARB files do not have yet.
///
/// Should move to lib/l10n/app_ar.arb and app_en.arb (AppLocalizations) when the ARB files are regenerated.
class AdDetailsTexts {
  final bool _ar;

  const AdDetailsTexts._(this._ar);

  factory AdDetailsTexts.of(BuildContext context) => AdDetailsTexts._(Localizations.localeOf(context).languageCode != 'en');

  String _t(String ar, String en) => _ar ? ar : en;

  String get pricePulse => _t('مؤشر السعر', 'Price pulse');

  String comparedWithCategory(int count) => _t('مقارنة بـ $count إعلانات من نفس الفئة', 'Compared with $count ads in this category');

  String comparedWithSimilar(int count) => _t('مقارنة بـ $count إعلانات مشابهة', 'Compared with $count similar ads');

  String get verdictBelow => _t('سعر أقل من المعتاد', 'Lower than usual');

  String get verdictTypical => _t('ضمن السعر المعتاد', 'Within the usual price');

  String get verdictAbove => _t('أعلى من المعتاد', 'Higher than usual');

  String cheaperThanMedian(int percent) => _t('أرخص من الوسيط بـ $percent%', '$percent% below the median');

  String pricierThanMedian(int percent) => _t('أغلى من الوسيط بـ $percent%', '$percent% above the median');

  String get closeToMedian => _t('قريب جداً من الوسيط', 'Very close to the median');

  String get median => _t('الوسيط', 'Median');

  String get thisAd => _t('هذا الإعلان', 'This ad');

  String get million => _t('مليون', 'M');

  String get billion => _t('مليار', 'B');

  String get thousand => _t('ألف', 'K');

  String get readMore => _t('اقرأ المزيد', 'Read more');

  String get readLess => _t('عرض أقل', 'Show less');

  String get seller => _t('البائع', 'Seller');

  String views(int count) => _t('$count مشاهدة', '$count views');

  String get viewProfile => _t('الملف الشخصي', 'Profile');

  String get publishedAds => _t('إعلان منشور', 'ads');

  String get aboutThisAd => _t('بخصوص الإعلان', 'About this ad');

  List<String> get quickReplies => _ar
      ? const ['هل ما زال متوفراً؟', 'ما هو آخر سعر؟', 'أين يمكنني المعاينة؟']
      : const ['Is it still available?', 'What is your best price?', 'Where can I see it?'];

  String get noRatingYet => _t('بلا تقييم بعد', 'No rating yet');

  /// 285000000 -> "285 مليون", 1250000000 -> "1.25 مليار", 950000 -> "950 ألف".
  String compactPrice(num price) {
    String trim(double v) {
      final fixed = v >= 100 ? v.toStringAsFixed(0) : v.toStringAsFixed(v >= 10 ? 1 : 2);
      return fixed.contains('.') ? fixed.replaceFirst(RegExp(r'\.?0+$'), '') : fixed;
    }

    if (price >= 1e9) return '${trim(price / 1e9)} $billion';
    if (price >= 1e6) return '${trim(price / 1e6)} $million';
    if (price >= 1e3) return '${trim(price / 1e3)} $thousand';
    return price.toString();
  }
}
