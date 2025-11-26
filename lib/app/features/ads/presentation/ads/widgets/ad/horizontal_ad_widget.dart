import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_widget_index_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/widgets/ad/ad_publisher_user_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_controller_provider.dart';
import '../../view_models/ad_view_model.dart';
import 'ad_image_widget.dart';
import 'ad_location_widget.dart';
import 'ad_price_widget.dart';
import 'ad_published_time_widget.dart';
import 'ad_title_widget.dart';

class HorizontalAdWidget extends ConsumerWidget {
  const HorizontalAdWidget({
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

    final index = ref.watch(
      adWidgetIndexProvider,
    );

    final viewModel = ref.watch(
      adsControllerProvider.select(
        (value) => index < value.filteredViewModels.length
            ? value.filteredViewModels[index]
            : AdViewModel.defaultObj(),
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
            AdPublisherUserWidget(
              userProfilePictureUri: userProfilePictureUri,
              username: username,
              userDefaultImage: appAssets.user,
            ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Ad image
          const AdImageWidget(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Title
          AdTitleWidget(
            title: title,
          ),

          // Price
          AdPriceWidget(
            price: price,
          ).addMargin(
            top: AppDimensions.marginOrPadding04,
          ),

          // Location
          if (location != null)
            AdLocationWidget(
              location: location,
            ).addMargin(
              bottom: AppDimensions.marginOrPadding04,
            ),

          // Publish time
          AdPublishedTimeWidget(
            formattedPublishedAt: formattedPublishedAt,
          ).addMargin(
            bottom: AppDimensions.marginOrPadding04,
          ),
        ],
      ),
    );
  }
}