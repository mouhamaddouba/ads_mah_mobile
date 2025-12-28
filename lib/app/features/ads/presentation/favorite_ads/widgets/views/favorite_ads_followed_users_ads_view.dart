import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'favorite_ads_followed_users_ads_list_view.dart';
import 'favorite_ads_followed_users_ads_users_view.dart';

class FavoriteAdsFollowedUsersAdsView extends StatelessWidget {
  const FavoriteAdsFollowedUsersAdsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Followed users ads tip
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.followedUsersAds,
            fontSize: AppDimensions.fontSize22,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // If an ad is no longer active tip
        AppTextWidget(
          context.localization.ifAnAdIsNoLongerActiveItWillAutomaticallyDisappearFromYourFavorites,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Show followed users
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            return IntrinsicWidth(
              child: AppButtonWidget(
                text: context.localization.showFollowedUsers,
                isGradient: false,
                color: AppColors.transparent,
                isBordered: true,
                borderColor: context.theme.colorScheme.onSurface,
                textColor: context.theme.colorScheme.onSurface,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding10,
                ),
                onPressed: () async {
                  final adsController = ref.read(
                    adsControllerProvider.notifier,
                  );

                  await context.showAlertDialog(
                    dialogTypeEnum: DialogTypeEnum.neutral,
                    onClose: () {},
                    content: FavoriteAdsFollowedUsersAdsUsersView(
                      adsController: adsController,
                    ),
                  );
                },
              ),
            );
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Ads list
        FavoriteAdsFollowedUsersAdsListView(),
      ],
    );
  }
}