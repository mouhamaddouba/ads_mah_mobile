import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AdStatWidget extends StatelessWidget {
  final IconData icon;
  final int value;

  const AdStatWidget({
    super.key,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icon
        AppIconWidget(
          iconData: icon,
          color: AppColors.gray09,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Content
        AppTextWidget(
          '$value',
          textColor: AppColors.gray09,
        ),
      ],
    );
  }
}