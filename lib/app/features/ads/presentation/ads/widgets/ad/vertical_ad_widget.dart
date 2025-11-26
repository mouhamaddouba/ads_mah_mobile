import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_widget_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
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

class VerticalAdWidget extends ConsumerWidget {
  const VerticalAdWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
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
          AdImageWidget(),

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
                AdTitleWidget(
                  title: title,
                ),

                // Price
                AdPriceWidget(
                  price: price,
                ).addMargin(
                  top: AppDimensions.marginOrPadding04,
                ),

                // Spacer
                const Spacer(),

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
}