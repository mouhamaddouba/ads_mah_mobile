import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/favorite_ads/providers/favorite_ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_info_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ad.dart';
import '../../../ads/ads_controller.dart';

class FavoriteAdsFollowedUsersAdsUsersView extends ConsumerWidget {
  final AdsController adsController;

  const FavoriteAdsFollowedUsersAdsUsersView({
    super.key,
    required this.adsController,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final currentUser = ref.read(
      favoriteAdsControllerProvider.select(
        (value) => value.currentUser,
      ),
    );

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          AppTextWidget(
            context.localization.followedUsers,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize20,
            textColor: context.theme.textTheme.bodySmall!.color,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Followed users list
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final appAssets = ref.read(
                appAssetsProvider,
              );

              final isLoadingFollowedUsers = ref.watch(
                favoriteAdsControllerProvider.select(
                  (value) => value.isLoadingFollowedUsers,
                ),
              );

              final followedUsers = ref.watch(
                favoriteAdsControllerProvider.select(
                  (value) => value.followedUsers,
                ),
              );

              final followedUsersAds = ref.watch(
                favoriteAdsControllerProvider.select(
                  (value) => value.followedUsersAds,
                ),
              );

              // Loading
              if (isLoadingFollowedUsers) {
                return const AppProgressWidget();
              }

              // Its a desert here
              if (followedUsers.isEmpty) {
                return Column(
                  children: [
                    // Image
                    AppImageWidget(
                      path: appAssets.noData,
                      width: double.infinity,
                      height: AppDimensions.height200,
                    ),

                    // Space
                    // const Gap(
                    //   AppDimensions.marginOrPadding10,
                    // ),

                    // You don't have followed users tip
                    AppTextWidget(
                      context.localization.youDontHaveFollowedUsers,
                      fontWeight: FontWeight.w800,
                    ),

                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Press the follow button tip
                    AppTextWidget(
                      context.localization.pressTheFollowButtonInAUsersProfileToNeverMissTheirAds,
                    ),
                  ],
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: followedUsers.length,
                padding: EdgeInsetsDirectional.zero,
                itemBuilder: (
                  BuildContext context,
                  int index,
                ) {
                  final followedUser = followedUsers[index];

                  return UserInfoWidget(
                    userInfo: followedUser,
                    isCurrentUser: false,
                    currentUserId: currentUser.id,
                    isWithBorder: false,
                    isWithGoToUserProfile: false,
                    isWithFollow: true,
                    onUserFollowToggled: (
                      int userId,
                      bool newIsFollowed,
                    ) {
                      if (!newIsFollowed) {
                        final unfollowedUserAds = followedUsersAds.where(
                          (
                            Ad ad,
                          ) {
                            return ad.user?.id == followedUser.id;
                          },
                        ).toList();

                        // final adsController = ref.read(
                        //   adsControllerProvider.notifier,
                        // );
                        adsController.removeAds(
                          ads: unfollowedUserAds,
                        );

                        final controller = ref.read(
                          favoriteAdsControllerProvider.notifier,
                        );
                        controller.removeFollowedUsers(
                          users: [
                            followedUsers.firstWhere(
                              (
                                UserInfo user,
                              ) {
                                return user.id == userId;
                              },
                            ),
                          ],
                        );
                      }
                    },
                  ).addMargin(
                    top: AppDimensions.marginOrPadding10,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}