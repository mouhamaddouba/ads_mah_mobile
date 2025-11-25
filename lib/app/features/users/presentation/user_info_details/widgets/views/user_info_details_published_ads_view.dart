import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'user_info_details_published_ads_ads_list_view.dart';
import 'user_info_details_published_ads_search_input_view.dart';
import 'user_info_details_published_ads_sort_input_view.dart';

class UserInfoDetailsPublishedAdsView extends StatelessWidget {
  const UserInfoDetailsPublishedAdsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        Row(
          children: [
            // Search input
            const Expanded(
              flex: 3,
              child: UserInfoDetailsPublishedAdsSearchInputView(),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Filter button
            Expanded(
              flex: 1,
              child: AppButtonWidget(
                text: context.localization.filter,
                isGradient: false,
                color: context.theme.colorScheme.surface,
                isBordered: true,
                textColor: context.theme.colorScheme.onSurface,
                borderColor: context.theme.colorScheme.onSurface,
                fontWeight: FontWeight.w400,
                icon: AppIconWidget(
                  iconData: Icons.tune_outlined,
                  size: AppDimensions.iconSize20,
                ),
                onPressed: () {},
              ),
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Sort
        Row(
          children: [
            // Title
            AppTextWidget(
              context.localization.sortBy,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Input
            const Expanded(
              child: UserInfoDetailsPublishedAdsSortInputView(),
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Ads list
        const UserInfoDetailsPublishedAdsAdsListView(),
      ],
    );
  }
}