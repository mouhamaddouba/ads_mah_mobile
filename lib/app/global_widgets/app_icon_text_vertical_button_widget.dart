import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_image_widget.dart';
import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppIconTextVerticalButtonWidget extends StatelessWidget {
  final String iconPath;
  final String text;
  final void Function()? onTap;

  const AppIconTextVerticalButtonWidget({
    super.key,
    required this.iconPath,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppRippleWidget(
      onTap: onTap,
      child: Container(
        width: AppDimensions.attachButtonContainerSize,
        height: AppDimensions.attachButtonContainerSize,
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              width: AppDimensions.attachButtonSize,
              height: AppDimensions.attachButtonSize,
              decoration: BoxDecoration(
                color: context.theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(
                  AppDimensions.attachButtonSize,
                ),
              ),
              child: Center(
                child: AppImageWidget(
                  path: iconPath,
                  color: AppColors.iconLight,
                  width: AppDimensions.iconSize24,
                  height: AppDimensions.iconSize24,
                ),
              ),
            ),

            // Space
            const SizedBox(
              height: AppDimensions.marginOrPadding06,
            ),

            // Text
            AppTextWidget(
              text,
              fontSize: AppDimensions.fontSize12,
              fontWeight: FontWeight.w500,
              textColor: context.theme.textTheme.titleMedium!.color,
            ),
          ],
        ),
      ),
    );
  }
}
