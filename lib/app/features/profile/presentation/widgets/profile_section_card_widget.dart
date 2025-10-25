import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/values/app_dimensions.dart';

class ProfileSectionCardWidget extends StatelessWidget {
  final String? imagePath;
  final IconData? icon;
  final String? title;
  final String? subTitle;
  final void Function()? onTap;

  const ProfileSectionCardWidget({
    super.key,
    this.imagePath,
    this.icon,
    this.title,
    this.subTitle,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final hasImage = imagePath != null;
    final hasIcon = icon != null;
    final hasTitle = title != null;
    final hasSubTitle = subTitle != null;

    return AppRippleWidget(
      onTap: onTap,
      child: AppContainerWidget(
        shadowTop: true,
        shadowBottom: true,
        shadowStart: true,
        shadowEnd: true,
        width: double.infinity,
        color: context.theme.cardColor,
        borderRadius: AppDimensions.radius08,
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            if (hasImage)
              AppImageWidget(
                path: imagePath,
                width: AppDimensions.width80,
                height: AppDimensions.height80,
                // color: context.theme.colorScheme.primary,
              ),

            // Icon
            if (hasIcon)
              AppIconWidget(
                iconData: icon,
                size: AppDimensions.iconSize64,
                color: context.theme.colorScheme.primary,
              ),

            // Space
            if (hasTitle)
              Gap(
                AppDimensions.marginOrPadding10,
              ),

            // Title
            if (hasTitle)
              AppTextWidget(
                title!,
                // textColor: context.theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: AppDimensions.fontSize24,
              ),

            // Space
            if (hasSubTitle)
              Gap(
                AppDimensions.marginOrPadding10,
              ),

            // Sub title
            if (hasSubTitle)
              AppTextWidget(
                subTitle!,
                // textColor: context.theme.colorScheme.primary,
                fontWeight: FontWeight.w400,
                fontSize: AppDimensions.fontSize18,
              ),
          ],
        ),
      ),
    );
  }
}