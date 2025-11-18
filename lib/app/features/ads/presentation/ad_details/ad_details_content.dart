import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_info_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ad_specs/ad_specs_view.dart';
import '../ad_specs/providers/ad_specs_specs_provider.dart';
import 'providers/ad_details_controller_provider.dart';
import 'widgets/views/ad_details_ad_description_view.dart';
import 'widgets/views/ad_details_ad_images_view.dart';
import 'widgets/views/ad_details_ad_location_view.dart';
import 'widgets/views/ad_details_ad_price_view.dart';
import 'widgets/views/ad_details_ad_title_view.dart';

class AdDetailsContent extends ConsumerWidget {
  const AdDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdDetailsViewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isLoadingAdDetailsViewModel,
      ),
    );

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    return ListView(
      children: [
        // Ad images
        const AdDetailsAdImagesView(), // Needs skeletonizer inside

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Rest of components with margin
        AppSkeletonizerWidget(
          isLoading: isLoadingAdDetailsViewModel,
          child: AppContainerWidget(
            padding: EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ad title
                const AdDetailsAdTitleView(),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Ad price
                const AdDetailsAdPriceView(),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Ad location
                const AdDetailsAdLocationView(),

                // Divider
                const AppDividerWidget(
                  color: AppColors.gray03,
                  height: AppDimensions.marginOrPadding60,
                ),

                // Publisher user
                UserInfoWidget(
                  userInfo: viewModel.data.user!,
                  isWithBorder: true,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                // Ad description title
                AppTextWidget(
                  context.localization.description,
                  fontSize: AppDimensions.fontSize24,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Ad description
                const AdDetailsAdDescriptionView(),

                // Divider
                const AppDividerWidget(
                  color: AppColors.gray03,
                  height: AppDimensions.marginOrPadding60,
                ),

                // Ad Specs
                ProviderScope(
                  overrides: [
                    adSpecsSpecsProvider.overrideWithValue(
                      viewModel.data.specs!,
                    ),
                  ],
                  child: const AdSpecsView(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}