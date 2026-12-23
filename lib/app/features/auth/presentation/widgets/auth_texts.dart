import 'package:flutter/widgets.dart';

/// Strings of the auth screens that the ARB files don't have yet.
class AuthTexts {
  final bool _ar;

  const AuthTexts._(this._ar);

  factory AuthTexts.of(BuildContext context) => AuthTexts._(Localizations.localeOf(context).languageCode == 'ar');

  String get welcomeBack => _ar ? 'أهلاً بعودتك' : 'Welcome back';

  String get loginSubtitle => _ar ? 'سجّل دخولك لتتابع إعلاناتك ورسائلك من حيث توقفت.' : 'Sign in to pick up your ads and messages where you left them.';

  String get registerTitle => _ar ? 'لنبدأ حسابك' : "Let's set up your account";

  String get forgotTitle => _ar ? 'لا تقلق، بنرجّعلك حسابك' : "Don't worry, we'll get you back in";

  String get demoAccount => _ar ? 'حساب تجريبي' : 'Demo account';

  String get demoHint => _ar ? 'اضغط لتعبئة البيانات تلقائياً' : 'Tap to fill it in';

  String get demoFilled => _ar ? 'تمت التعبئة' : 'Filled';

  String get or => _ar ? 'أو' : 'or';

  String get step => _ar ? 'الخطوة' : 'Step';

  String get of => _ar ? 'من' : 'of';
}
