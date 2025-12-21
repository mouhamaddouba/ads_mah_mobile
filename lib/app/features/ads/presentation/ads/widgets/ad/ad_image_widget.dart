import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_status_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_boost_enum.dart';
import '../../../../domain/entities/ad_boost.dart';
import '../../providers/ad_widget_is_with_boosts_tags_provider.dart';
import '../../providers/ad_widget_is_with_favorite_provider.dart';
import '../../providers/ad_widget_variation_provider.dart';
import '../../providers/ad_widget_view_model_provider.dart';
import '../../providers/ads_controller_provider.dart';
import 'ad_favorite_button_widget.dart';

class AdImageWidget extends ConsumerWidget {
  const AdImageWidget({
    super.key,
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

    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final widgetVariation = ref.watch(
      adWidgetVariationProvider,
    );

    final isWithFavorite = ref.watch(
      adWidgetIsWithFavoriteProvider,
    );

    final isWithBoostsTags = ref.watch(
      adWidgetIsWithBoostsTagsProvider,
    );

    final adImages = viewModel.data.images;
    final adFirstImageUri = adImages?.firstOrNull?.uri;
    final boosts = viewModel.data.boosts;
    final adId = viewModel.data.id!;
    final status = viewModel.data.status;

    final imageWidget = AppImageWidget(
      path: adFirstImageUri ?? appAssets.ad,
      width: widgetVariation.isVertical ? AppDimensions.width125 : AppDimensions.width225,
      height: widgetVariation.isVertical ? AppDimensions.height200 : AppDimensions.height300,
      fit: BoxFit.cover,
      isRounded: true,
      radius: switch (widgetVariation) {
        AdWidgetVariationEnum.horizontal => AppDimensions.radius08,
        AdWidgetVariationEnum.vertical => AppDimensions.zero,
        AdWidgetVariationEnum.manage => AppDimensions.radius08,
      },
      onPressed: () {
        if (status == AdStatusEnum.draft) {
          return;
        }

        final controller = ref.read(
          adsControllerProvider.notifier,
        );
        controller.toAdDetails(
          adId: adId,
        );
      },
    );

    return Stack(
      children: [
        // Image
        if (status == AdStatusEnum.draft)
          ColorFiltered(
            colorFilter: ColorFilter.mode(
              AppColors.black00.applyOpacity(
                value: 0.2,
              ),
              BlendMode.dstIn,
            ),
            child: imageWidget,
          ),

        if (status != AdStatusEnum.draft) imageWidget,

        // Draft text
        if (status == AdStatusEnum.draft)
          Positioned.fill(
            child: Center(
              child: AppTextWidget(
                context.localization.draft,
              ),
            ),
          ),

        PositionedDirectional(
          top: AppDimensions.offset10,
          start: AppDimensions.offset10,
          end: AppDimensions.offset10,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Boosts
              if (isWithBoostsTags && boosts.isNotNullOrEmpty)
                Expanded(
                  child: Wrap(
                    spacing: AppDimensions.marginOrPadding10,
                    runSpacing: AppDimensions.marginOrPadding10,
                    children: boosts!.map(
                      (
                        AdBoost boost,
                      ) {
                        return AppSkeletonizerWidget(
                          isLoading: isLoadingAdViewModels,
                          isIgnore: true,
                          child: AppTextWidget(
                            switch (boost.type) {
                              AdBoostTypeEnum.special => context.localization.special,
                              AdBoostTypeEnum.prioritized => context.localization.prioritized,
                              AdBoostTypeEnum.urgent => context.localization.urgent,
                            },
                            backgroundRadius: AppDimensions.radius05,
                            fontWeight: FontWeight.w800,
                            fontSize: AppDimensions.fontSize14,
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

              // Spacer
              if (!(isWithBoostsTags && boosts.isNotNullOrEmpty)) const Spacer(),

              // Favorite button
              if (isWithFavorite && widgetVariation != AdWidgetVariationEnum.manage)
                const AdFavoriteButtonWidget().addMargin(
                  start: AppDimensions.marginOrPadding10,
                ),
            ],
          ),
        ),
      ],
    );
  }
}