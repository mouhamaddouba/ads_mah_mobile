import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class GeneralOperationsSheetOperationWidget extends StatelessWidget {
  final String title;
  final IconData iconData;
  final void Function()? onTap;
  final Color? color;

  const GeneralOperationsSheetOperationWidget({
    super.key,
    required this.title,
    required this.iconData,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      title,
      fontSize: AppDimensions.fontSize16,
      textColor: color ?? context.theme.textTheme.titleMedium!.color,
      prefix: AppIconWidget(
        iconData: iconData,
        size: AppDimensions.iconSize22,
        color: context.theme.textTheme.titleMedium!
            .copyWith(
              color: color ?? AppColors.black02,
            )
            .color,
      ),
      prefixSpace: AppDimensions.marginOrPadding10,
      withBackground: true,
      backgroundRadius: AppDimensions.radius08,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      onWidgetTap: onTap == null
          ? null
          : () {
              onTap!();
            },
    );
  }
}
