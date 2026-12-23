import 'package:flutter/widgets.dart';

/// Small strings of the chat screens that the ARB files don't have yet.
class ChatTexts {
  final bool _ar;

  const ChatTexts._(this._ar);

  factory ChatTexts.of(BuildContext context) => ChatTexts._(Localizations.localeOf(context).languageCode == 'ar');

  String get conversations => _ar ? 'محادثة' : 'conversations';

  String get unread => _ar ? 'غير مقروءة' : 'unread';

  String get allCaughtUp => _ar ? 'كل الرسائل مقروءة' : 'All caught up';

  String get you => _ar ? 'أنت: ' : 'You: ';

  String get select => _ar ? 'تحديد' : 'Select';

  String get done => _ar ? 'تم' : 'Done';

  String get selected => _ar ? 'محددة' : 'selected';

  String get delete => _ar ? 'حذف' : 'Delete';

  String get emptyTitle => _ar ? 'لا محادثات بعد' : 'No conversations yet';

  String get emptyBody => _ar ? 'حين تراسل بائعاً عن إعلان، ستجد المحادثة هنا.' : 'When you message a seller about an ad, the conversation lands here.';

  String get aboutThisAd => _ar ? 'المحادثة حول' : 'Talking about';

  String get viewAd => _ar ? 'عرض' : 'View';

  String get read => _ar ? 'قُرئت' : 'Read';

  String get now => _ar ? 'الآن' : 'now';

  String get sayHello => _ar ? 'ابدأ المحادثة بتحية لطيفة' : 'Start with a friendly hello';

  String get tapToRetry => _ar ? 'لم تُرسل، اضغط لإعادة المحاولة' : 'Not sent, tap to retry';
}
