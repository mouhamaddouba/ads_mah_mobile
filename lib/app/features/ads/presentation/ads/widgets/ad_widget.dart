import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad_boost.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_widget_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ad_widget_is_vertical_provider.dart';
import '../providers/ad_widget_is_with_boosts_tags_provider.dart';
import '../providers/ad_widget_is_with_favorite_provider.dart';
import '../providers/ads_controller_provider.dart';
import '../view_models/ad_view_model.dart';
import 'views/ad_widget_favorite_button_view.dart';

class AdWidget extends ConsumerWidget {
  const AdWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdViewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.isLoadingAdViewModels,
      ),
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdViewModels,
      child: _buildAd(
        context: context,
        ref: ref,
      ),
    );
  }
}

Widget _buildAd({
  required BuildContext context,
  required WidgetRef ref,
}) {
  final isVertical = ref.watch(
    adWidgetIsVerticalProvider,
  );

  return isVertical
      ? _buildVerticalAd(
          context: context,
          ref: ref,
        )
      : _buildHorizontalAd(
          context: context,
          ref: ref,
        );
}

Widget _buildHorizontalAd({
  required BuildContext context,
  required WidgetRef ref,
}) {
  final appAssets = ref.watch(
    appAssetsProvider,
  );

  final index = ref.watch(
    adWidgetIndexProvider,
  );

  final viewModel = ref.watch(
    adsControllerProvider.select(
      (value) => index < value.viewModels.length ? value.viewModels[index] : AdViewModel.defaultObj(),
    ),
  );

  final user = viewModel.data.user;
  final userProfilePictureUri = user?.profilePictureUri;
  final username = user?.username;
  final title = viewModel.data.title;
  final price = viewModel.data.price;
  final location = viewModel.data.location;
  final formattedPublishedAt = viewModel.data.formattedPublishedAt!;

  return SizedBox(
    width: AppDimensions.width225,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Publisher user
        if (user != null)
          _buildPublisherUser(
            userProfilePictureUri: userProfilePictureUri,
            username: username,
            userDefaultImage: appAssets.user,
          ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Ad image
        _buildAdImage(
          context: context,
          ref: ref,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        _buildTitle(
          title: title,
        ),

        // Price
        _buildPrice(
          price: price,
          context: context,
        ).addMargin(
          top: AppDimensions.marginOrPadding04,
        ),

        // Location
        if (location != null)
          _buildLocation(
            location: location,
          ).addMargin(
            bottom: AppDimensions.marginOrPadding04,
          ),

        // Publish time
        _buildPublishTime(
          formattedPublishedAt: formattedPublishedAt,
        ).addMargin(
          bottom: AppDimensions.marginOrPadding04,
        ),
      ],
    ),
  );
}

Widget _buildVerticalAd({
  required BuildContext context,
  required WidgetRef ref,
}) {
  final index = ref.watch(
    adWidgetIndexProvider,
  );

  final viewModel = ref.watch(
    adsControllerProvider.select(
      (value) => index < value.viewModels.length ? value.viewModels[index] : AdViewModel.defaultObj(),
    ),
  );

  final title = viewModel.data.title;
  final price = viewModel.data.price;
  final location = viewModel.data.location;
  final formattedPublishedAt = viewModel.data.formattedPublishedAt!;

  return AppContainerWidget(
    padding: EdgeInsetsDirectional.zero,
    height: AppDimensions.height200,
    border: Border.all(
      color: AppColors.gray03,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ad image
        _buildAdImage(
          context: context,
          ref: ref,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Title
              _buildTitle(
                title: title,
              ),

              // Price
              _buildPrice(
                price: price,
                context: context,
              ).addMargin(
                top: AppDimensions.marginOrPadding04,
              ),

              // Spacer
              const Spacer(),

              // Location
              if (location != null)
                _buildLocation(
                  location: location,
                ).addMargin(
                  bottom: AppDimensions.marginOrPadding04,
                ),

              // Publish time
              _buildPublishTime(
                formattedPublishedAt: formattedPublishedAt,
              ).addMargin(
                bottom: AppDimensions.marginOrPadding04,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildPublisherUser({
  required String? userProfilePictureUri,
  required String? username,
  required String userDefaultImage,
}) {
  return Row(
    children: [
      // Avatar
      AppImageWidget(
        path: userProfilePictureUri ?? userDefaultImage,
        width: AppDimensions.width30,
        height: AppDimensions.height30,
        radius: AppDimensions.radius30,
        backgroundColor: userProfilePictureUri != null ? null : AppColors.gray10,
        isPadding: userProfilePictureUri == null,
        paddingValue:
            userProfilePictureUri != null ? AppDimensions.zero : AppDimensions.marginOrPadding06,
        fit: BoxFit.cover,
        isRounded: true,
        isCircle: true,
        isCenter: true,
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
  );
}

Widget _buildAdImage({
  required BuildContext context,
  required WidgetRef ref,
}) {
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

  final viewModel = ref.watch(
    adsControllerProvider.select(
      (value) => index < value.viewModels.length ? value.viewModels[index] : AdViewModel.defaultObj(),
    ),
  );

  final isVertical = ref.watch(
    adWidgetIsVerticalProvider,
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

  return Stack(
    children: [
      // Image
      AppImageWidget(
        path: adFirstImageUri ?? appAssets.ad,
        width: isVertical ? AppDimensions.width125 : AppDimensions.width225,
        height: isVertical ? AppDimensions.height200 : AppDimensions.height300,
        fit: BoxFit.cover,
        isRounded: true,
        radius: isVertical ? AppDimensions.zero : AppDimensions.radius08,
        onPressed: () async {
          final controller = ref.read(
            adsControllerProvider.notifier,
          );
          controller.toAdDetails(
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
                        isIgnoreWidget: true,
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
            if (isWithFavorite)
              const AdWidgetFavoriteButtonView().addMargin(
                start: AppDimensions.marginOrPadding10,
              ),
          ],
        ),
      ),
    ],
  );
}

Widget _buildTitle({
  required String? title,
}) {
  return AppTextWidget(
    title ?? '',
    maxLines: 2,
    fontWeight: FontWeight.w800,
  );
}

Widget _buildPrice({
  required double? price,
  required BuildContext context,
}) {
  return AppTextWidget(
    price == null
        ? context.localization.freeGiveAway
        : '${AppFormatUtils.formatPrice(
            price: price,
          )} ${context.localization.sp}',
    maxLines: 2,
    fontWeight: FontWeight.w800,
  );
}

Widget _buildLocation({
  required String? location,
}) {
  return AppTextWidget(
    location ?? '',
    maxLines: 2,
    textColor: AppColors.gray09,
  );
}

Widget _buildPublishTime({
  required String? formattedPublishedAt,
}) {
  return AppTextWidget(
    formattedPublishedAt ?? '',
    maxLines: 1,
    fontSize: AppDimensions.fontSize14,
    textColor: AppColors.gray09,
  );
}