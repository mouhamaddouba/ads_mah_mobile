import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_view_model_provider.dart';
import 'ad_image_widget.dart';
import 'ad_location_widget.dart';
import 'ad_price_widget.dart';
import 'ad_published_time_widget.dart';
import 'ad_publisher_user_widget.dart';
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

    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final user = viewModel.data.user;
    final title = viewModel.data.title;
    final price = viewModel.data.price;
    final location = viewModel.data.location;
    final formattedPublishedAt = viewModel.data.formattedPublishedAt!;

    return AppContainerWidget(
      width: AppDimensions.width225,
      padding: EdgeInsetsDirectional.zero,
      color: AppColors.transparent,
      borderRadius: AppDimensions.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Publisher user
          if (user != null) const AdPublisherUserWidget(),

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