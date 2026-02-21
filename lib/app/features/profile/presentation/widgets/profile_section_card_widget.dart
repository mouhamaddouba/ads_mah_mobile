import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/values/app_dimensions.dart';

class ProfileSectionCardWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subTitle;
  final void Function()? onTap;

  const ProfileSectionCardWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subTitle,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      onTap: onTap,
      shadowTop: true,
      shadowBottom: true,
      shadowStart: true,
      shadowEnd: true,
      width: double.infinity,
      // border: Border.all(
      //   width: AppDimensions.borderWidth,
      //   color: AppColors.gray03,
      // ),
      // color: context.theme.cardColor,
      // color: AppColors.fillingSecondary,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          AppImageWidget(
            path: imagePath,
            width: AppDimensions.width80,
            height: AppDimensions.height80,
            color: context.theme.colorScheme.primary,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Title
          AppTextWidget(
            title,
            // textColor: context.theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
            fontSize: AppDimensions.fontSize24,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Sub title
          AppTextWidget(
            subTitle,
            // textColor: context.theme.colorScheme.primary,
            fontWeight: FontWeight.w400,
            fontSize: AppDimensions.fontSize18,
          ),
        ],
      ),
    );
  }
}
