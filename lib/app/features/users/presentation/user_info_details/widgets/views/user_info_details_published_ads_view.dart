import 'package:flutter/material.dart';

import 'user_info_details_published_ads_ads_list_view.dart';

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
        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),

        // Sort
        // Row(
        //   children: [
        //     // Title
        //     AppTextWidget(
        //       context.localization.sortBy,
        //     ),
        //
        //     // Space
        //     const Gap(
        //       AppDimensions.marginOrPadding10,
        //     ),
        //
        //     // Input
        //     const Expanded(
        //       child: UserInfoDetailsPublishedAdsSortInputView(),
        //     ),
        //   ],
        // ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding24,
        // ),

        // Ads list
        const UserInfoDetailsPublishedAdsAdsListView(),
      ],
    );
  }
}