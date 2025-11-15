import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_widget_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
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
  Widget build(BuildContext context,
      WidgetRef ref,) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final index = ref.watch(
      adWidgetIndexProvider,
    );

    final viewModels = ref.watch(
      adsControllerProvider.select(
            (value) => value.viewModels,
      ),
    );

    // final viewModel = viewModels[index];
    // final id = viewModel.data.id;

    return SizedBox(
      width: AppDimensions.width200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Publisher user
          Row(
            children: [
              // Avatar
              AppIconWidget(
                iconData: Icons.person,
                size: 20,
                color: AppColors.white01,
                withBackground: true,
                backgroundSize: 30,
                backgroundColor: AppColors.gray00,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Username
              Expanded(
                child: AppTextWidget(
                  'usernamePlaceholderusernamePlaceholder',
                  maxLines: 2,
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
                path:
                'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
                fit: BoxFit.cover,
                width: AppDimensions.width200,
                height: AppDimensions.height300,
                isRounded: true,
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
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          // Loop through ad boost list
                          children: List.generate(
                            3, // boosts length
                                (int index,) {
                              return AppTextWidget(
                                textAlign: TextAlign.center,
                                context.localization.urgent,
                                isChip: true,
                                withBackground: true,
                                textColor: context.theme.colorScheme.onPrimary,
                                backgroundColor: context.theme.primaryColor,
                              );
                            },
                          ),
                        ),
                      ),

                    // Favorite button
                    if (isWithFavorite)
                      AppIconWidget(
                        iconData: Icons.favorite_outline,
                        withBackground: true,
                        backgroundColor: context.theme.colorScheme.surface,
                        color: context.theme.colorScheme.onSurface,
                        enableBackgroundColor: true,
                        size: AppDimensions.iconSize20,
                        backgroundSize: AppDimensions.iconSize30,
                        onTap: () {},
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
            'فرن هاي لايف 5 رؤوس عنوان عنوان عنوان',
            maxLines: 2,
            fontWeight: FontWeight.w800,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Price
          AppTextWidget(
            '7000000 SP',
            fontWeight: FontWeight.w800,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Location
          AppTextWidget(
            'موقع موقع موقع موقع موقع موقع',
            maxLines: 2,
            textColor: AppColors.gray09,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Publish time
          AppTextWidget(
            '11/10/205 - 10:13 PM',
            fontSize: AppDimensions.fontSize14,
            textColor: AppColors.gray09,
          ),
        ],
      ),
    );
  }
}