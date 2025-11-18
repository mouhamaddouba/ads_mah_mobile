import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad_boost.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_widget_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_controller_provider.dart';

class AdWidget extends ConsumerWidget {
  final bool isWithBoostsTags;
  final bool isWithFavorite;

  const AdWidget({
    super.key,
    this.isWithBoostsTags = true,
    this.isWithFavorite = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.watch(
      appAssetsProvider,
    );

    final isLoadingAdViewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.isLoadingAdViewModels,
      ),
    );

    final index = ref.watch(
      adWidgetIndexProvider,
    );

    final viewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];
    final userProfilePictureUri = viewModel.data.user!.profilePictureUri;
    final username = viewModel.data.user!.username;
    final adFirstImageUri = viewModel.data.images!.first.uri;
    final boosts = viewModel.data.boosts;
    final title = viewModel.data.title!;
    final price = viewModel.data.price;
    final location = viewModel.data.location;
    final formattedPublishedAt = viewModel.data.formattedPublishedAt!;
    final adId = viewModel.data.id!;

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdViewModels,
      child: SizedBox(
        width: AppDimensions.width225,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Publisher user
            Row(
              children: [
                // Avatar
                if (userProfilePictureUri == null)
                  AppSkeletonizerWidget(
                    isLoading: isLoadingAdViewModels,
                    isShadeWidget: true,
                    child: AppIconWidget(
                      iconData: Icons.person,
                      size: AppDimensions.iconSize24,
                      color: context.theme.primaryColor,
                      withBackground: true,
                      backgroundSize: AppDimensions.iconSize30,
                      backgroundColor: AppColors.fillingSecondary,
                    ),
                  ),
                if (userProfilePictureUri != null)
                  AppImageWidget(
                    path: userProfilePictureUri,
                    width: AppDimensions.width30,
                    height: AppDimensions.height30,
                    radius: AppDimensions.radius30,
                    fit: BoxFit.cover,
                    isRounded: true,
                  ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Username
                Expanded(
                  child: AppTextWidget(
                    username ?? '',
                    maxLines: 1,
                  ),
                ),
              ],
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Ad
            Stack(
              children: [
                // Image
                AppImageWidget(
                  path: adFirstImageUri ?? appAssets.ad,
                  width: AppDimensions.width225,
                  height: AppDimensions.height300,
                  fit: BoxFit.cover,
                  isRounded: true,
                  onPressed: () async {
                    final controller = ref.read(
                      adsControllerProvider.notifier,
                    );
                    controller.goToAdDetails(
                      adId: adId,
                    );
                  },
                ),

                PositionedDirectional(
                  top: AppDimensions.offset10,
                  start: AppDimensions.offset10,
                  end: AppDimensions.offset10,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Boosts
                      if (isWithBoostsTags)
                        Expanded(
                          child: boosts == null || boosts.isEmpty
                              ? SizedBox()
                              : Wrap(
                                  spacing: AppDimensions.marginOrPadding10,
                                  runSpacing: AppDimensions.marginOrPadding10,
                                  children: boosts.map(
                                    (
                                      AdBoost boost,
                                    ) {
                                      return AppSkeletonizerWidget(
                                        isLoading: isLoadingAdViewModels,
                                        isIgnoreWidget: true,
                                        child: AppTextWidget(
                                          switch (boost.type) {
                                            AdBoostTypeEnum.special => context.localization.special,
                                            AdBoostTypeEnum.prioritized =>
                                              context.localization.prioritized,
                                            AdBoostTypeEnum.urgent => context.localization.urgent,
                                          },
                                          backgroundRadius: AppDimensions.radius05,
                                          fontWeight: FontWeight.w800,
                                          textAlign: TextAlign.center,
                                          isChip: true,
                                          withBackground: true,
                                          textColor: context.theme.colorScheme.onPrimary,
                                          backgroundColor: switch (boost.type) {
                                            AdBoostTypeEnum.special => AppColors.green05,
                                            AdBoostTypeEnum.prioritized => AppColors.blue01,
                                            AdBoostTypeEnum.urgent => AppColors.red02,
                                          },
                                        ),
                                      );
                                    },
                                  ).toList(),
                                ),
                        ),

                      // Space
                      if (isWithFavorite)
                        const Gap(
                          AppDimensions.marginOrPadding10,
                        ),

                      // Favorite button
                      if (isWithFavorite)
                        AppSkeletonizerWidget(
                          isLoading: isLoadingAdViewModels,
                          isIgnoreWidget: true,
                          child: AppIconWidget(
                            // Maybe change to app icon button widget or button widget with icon
                            iconData: Icons.favorite_outline,
                            withBackground: true,
                            backgroundColor: context.theme.colorScheme.surface,
                            color: context.theme.colorScheme.onSurface,
                            enableBackgroundColor: true,
                            size: AppDimensions.iconSize20,
                            backgroundSize: AppDimensions.iconSize30,
                            onTap: () {},
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Title
            AppTextWidget(
              title,
              maxLines: 2,
              fontWeight: FontWeight.w800,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding04,
            ),

            // Price
            AppTextWidget(
              price == null
                  ? context.localization.freeGiveAway
                  : '${AppFormatUtils.formatPrice(
                      price: price,
                    )} ${context.localization.sp}',
              maxLines: 2,
              fontWeight: FontWeight.w800,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding04,
            ),

            // Location
            if (location != null)
              AppTextWidget(
                location,
                maxLines: 2,
                textColor: AppColors.gray09,
              ),

            // Space
            if (location != null)
              const Gap(
                AppDimensions.marginOrPadding04,
              ),

            // Publish time
            AppTextWidget(
              formattedPublishedAt,
              maxLines: 1,
              fontSize: AppDimensions.fontSize14,
              textColor: AppColors.gray09,
            ),
          ],
        ),
      ),
    );
  }
}