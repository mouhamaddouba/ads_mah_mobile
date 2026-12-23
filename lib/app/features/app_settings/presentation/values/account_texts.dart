import 'package:flutter/widgets.dart';

/// Strings of the redesigned account tab that the ARB files do not have yet.
///
/// Should move to lib/l10n/app_ar.arb and app_en.arb (AppLocalizations) when the ARB files are regenerated.
class AccountTexts {
  final bool _ar;

  const AccountTexts._(this._ar);

  factory AccountTexts.of(BuildContext context) => AccountTexts._(Localizations.localeOf(context).languageCode != 'en');

  String _t(String ar, String en) => _ar ? ar : en;

  String get account => _t('حسابي', 'Account');

  String get accountGuestSubtitle => _t('تصفّح كضيف', 'Browsing as a guest');

  String get viewProfile => _t('عرض الملف الشخصي', 'View profile');

  String get ads => _t('إعلانات', 'Ads');

  String get views => _t('مشاهدات', 'Views');

  String get saved => _t('محفوظة', 'Saved');

  String get marketplace => _t('السوق', 'Marketplace');

  String get accountGroup => _t('الحساب', 'Account');

  String get preferences => _t('التفضيلات', 'Preferences');

  String get aboutGroup => _t('عن التطبيق', 'About');

  String get myAdsSubtitle => _t('إدارة، إيقاف وتمييز إعلاناتك', 'Manage, pause and boost your ads');

  String get favoritesSubtitle => _t('ما حفظته ومن تتابعهم', 'What you saved and who you follow');

  String get messagesSubtitle => _t('محادثاتك مع البائعين والمشترين', 'Your chats with buyers and sellers');

  String unreadCount(int count) => _t('$count غير مقروءة', '$count unread');

  String get publishSubtitle => _t('بخطوات قليلة وهادئة', 'In a few calm steps');

  String get personalInfo => _t('المعلومات الشخصية', 'Personal information');

  String get personalInfoSubtitle => _t('الاسم، البريد، مكان الإقامة', 'Name, email, residence');

  String get securitySubtitle => _t('كلمة المرور والتحقق بخطوتين', 'Password and two-step verification');

  String get darkMode => _t('الوضع الليلي', 'Dark mode');

  String get darkModeOn => _t('هادئ على العين ليلاً', 'Easy on the eyes at night');

  String get darkModeOff => _t('ورق دافئ ونهاري', 'Warm daylight paper');

  String get language => _t('اللغة', 'Language');

  String get logout => _t('تسجيل الخروج', 'Log out');

  String get logoutConfirm => _t('هل تريد تسجيل الخروج من حسابك؟', 'Do you want to log out of your account?');

  String get guestTitle => _t('أهلاً بك في طلبك هون', 'Welcome to Talabak Hon');

  String get guestMessage =>
      _t('سجّل دخولك لتنشر إعلاناتك، تحفظ ما يعجبك وتراسل البائعين مباشرة.', 'Sign in to publish ads, save what you like and message sellers directly.');

  String get guestPerkPublish => _t('انشر مجاناً', 'Publish free');

  String get guestPerkSave => _t('احفظ ما يعجبك', 'Save favorites');

  String get guestPerkChat => _t('راسل البائعين', 'Chat with sellers');

  String get signIn => _t('تسجيل الدخول', 'Sign in');

  String get createAccount => _t('إنشاء حساب', 'Create account');

  String get profileStrength => _t('قوة ملفك', 'Profile strength');

  String profileStrengthHint(int percent) => percent >= 100
      ? _t('ملفك مكتمل، المشترون يثقون أكثر', 'Your profile is complete, buyers trust it more')
      : _t('الملفات المكتملة تحصل على ردود أسرع', 'Complete profiles get faster replies');

  String get addPhoto => _t('صورة شخصية', 'Photo');

  String get addBio => _t('نبذة عنك', 'Bio');

  String get addResidence => _t('مكان الإقامة', 'Residence');

  String get addBirthDate => _t('تاريخ الميلاد', 'Birth date');

  String get enableTwoFactor => _t('التحقق بخطوتين', 'Two-step');

  String get verifyEmail => _t('تأكيد البريد', 'Verify email');

  String version(String v) => _t('الإصدار $v', 'Version $v');

  String get madeWithCare => _t('صُنع بعناية', 'Made with care');
}
