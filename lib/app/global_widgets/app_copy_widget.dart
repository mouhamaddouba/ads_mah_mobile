import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_clipboard_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';

class AppCopyWidget extends StatelessWidget {
  final String text;

  const AppCopyWidget({
    super.key,
    required this.text,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppIconWidget(
      onTap: () {
        AppClipboardUtils.copy(
          text: text,
          context: context,
        );
      },
      iconData: Icons.copy_rounded,
      size: AppDimensions.iconSize20,
      color: context.theme.textTheme.displayMedium?.color,
    );
  }
}
