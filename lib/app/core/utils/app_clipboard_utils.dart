import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract class AppClipboardUtils {
  static Future<void> copy({
    required String text,
    required BuildContext context,
  }) async {
    Clipboard.setData(
      ClipboardData(
        text: text,
      ),
    );

    context.showToast(
      context.localization.textCopiedToClipboard,
      isSuccess: true,
    );
  }
}
