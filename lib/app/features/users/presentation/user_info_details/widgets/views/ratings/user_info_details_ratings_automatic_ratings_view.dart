import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UserInfoDetailsRatingsAutomaticRatingsView extends ConsumerWidget {
  const UserInfoDetailsRatingsAutomaticRatingsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Row(
      children: [
        // Title
        AppTextWidget(
          context.localization.automaticRatings,
          fontSize: AppDimensions.fontSize18,
          children: [
            // Count
            AppTextWidget(
              ' (99)',
              fontSize: AppDimensions.fontSize18,
            ),
          ],
        ),

        // Spacer
        const Spacer(),

        // Star icon
        AppIconWidget(
          iconData: Icons.star,
          color: AppColors.yellow01,
        ),

        // Ratings number
        AppTextWidget(
          '5',
          fontSize: AppDimensions.fontSize18,
          fontWeight: FontWeight.w800,
        ),
      ],
    );
  }
}