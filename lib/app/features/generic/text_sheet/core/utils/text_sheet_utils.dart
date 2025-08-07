import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/generic/text_sheet/text_sheet_view.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/cupertino.dart';

abstract class TextSheetUtils {
  static Future<String?> addNote({
    required BuildContext context,
    required String title,
    String? initialText,
    bool isEnabled = true,
  }) async {
    final result = await context.showAppModalBottomSheet(
      widget: TextSheetView(
        title: title,
        initialText: initialText,
        isEnabled: isEnabled,
      ),
    );

    final resultIsNotNull = result != null;

    if (resultIsNotNull) {
      final text = result[AppRouterKeys.text] as String?;
      return text;
    }

    return null;
  }
}
