import 'package:flutter/widgets.dart';

/// Strings added with the home redesign (not in the ARB files yet).
class HomeTexts {
  final bool _ar;

  HomeTexts.of(BuildContext context) : _ar = Localizations.localeOf(context).languageCode == 'ar';

  String greeting(DateTime now) {
    final h = now.hour;
    if (h < 12) return _ar ? 'صباح الخير' : 'Good morning';
    if (h < 18) return _ar ? 'نهارك سعيد' : 'Good afternoon';
    return _ar ? 'مساء الخير' : 'Good evening';
  }

  String get subtitle => _ar ? 'شو حابب تلاقي اليوم؟' : 'What are you looking for today?';
  String get searchHint => _ar ? 'ابحث عن سيارة، شقة، موبايل…' : 'Search cars, flats, phones…';
  String get spotlight => _ar ? 'مميّز اليوم' : 'Today\'s spotlight';
  String get spotlightHint => _ar ? 'إعلانات مروّجة مختارة' : 'Hand-picked promoted ads';
  String get categories => _ar ? 'تصفّح الأقسام' : 'Browse categories';
  String get latest => _ar ? 'أحدث الإعلانات' : 'Latest ads';
  String get sellTitle => _ar ? 'عندك شي ما عاد تحتاجه؟' : 'Got something you don\'t need?';
  String get sellSubtitle => _ar ? 'انشر إعلانك خلال دقيقة واوصل لآلاف المشترين' : 'Post it in a minute and reach thousands of buyers';
  String get seeAll => _ar ? 'عرض الكل' : 'See all';
}
