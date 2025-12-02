import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AdsFilterHeaderWidget extends StatelessWidget {
  final String title;

  const AdsFilterHeaderWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Icon
        AppIconWidget(
          iconData: Icons.list,
          size: AppDimensions.iconSize20,
          withBackground: true,
          backgroundSize: AppDimensions.iconSize30,
          backgroundColor: AppColors.fillingSecondary,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        AppTextWidget(
          title,
          fontWeight: FontWeight.w800,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}