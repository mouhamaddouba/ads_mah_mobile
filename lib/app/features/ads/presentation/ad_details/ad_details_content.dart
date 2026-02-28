import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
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
import '../ads/ads_controller.dart';
import '../ads/ads_view.dart';
import '../ads/providers/ads_ads_provider.dart';
import '../ads/providers/ads_controller_provider.dart';
import 'providers/ad_details_controller_provider.dart';
import 'widgets/views/ad_details_ad_complaint_view.dart';
import 'widgets/views/ad_details_ad_description_view.dart';
import 'widgets/views/ad_details_ad_images_view.dart';
import 'widgets/views/ad_details_ad_address_chip_view.dart';
import 'widgets/views/ad_details_ad_price_view.dart';
import 'widgets/views/ad_details_ad_title_view.dart';
import 'widgets/views/ad_details_manage_my_ad_view.dart';
// import 'widgets/views/ad_details_ad_address_view.dart'; // Future use?

class AdDetailsContent extends ConsumerWidget {
  const AdDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // ... existing imports ...
    final isLoadingAdDetailsViewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isLoadingAdDetailsViewModel,
      ),
    );

    final isFailedLoading = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isFailedLoading,
      ),
    );

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final currentUser = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.currentUser,
      ),
    );

    final isCurrentUserAd = viewModel.data.user?.id == currentUser?.id;

    // No data
    if (isFailedLoading) {
      return const SizedBox.shrink();
    }

    return ListView(
      children: [
        AdDetailsAdImagesView(
          isCurrentUser: isCurrentUserAd,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Rest of components with margin
        AppContainerWidget(
          padding: EdgeInsetsDirectional.only(
            start: AppDimensions.marginOrPadding16,
            end: AppDimensions.marginOrPadding16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ad title
              AppSkeletonizerWidget(
                isLoading: isLoadingAdDetailsViewModel,
                child: const AdDetailsAdTitleView(),
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Ad price
              AppSkeletonizerWidget(
                isLoading: isLoadingAdDetailsViewModel,
                child: const AdDetailsAdPriceView(),
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Ad address chip
              AppSkeletonizerWidget(
                isLoading: isLoadingAdDetailsViewModel,
                isShade: true,
                child: const AdDetailsAdAddressChipView(),
              ),

              // Manage my ad space
              if (isCurrentUserAd)
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

              // Manage my ad
              if (isCurrentUserAd) const AdDetailsManageMyAdView(),

              // Divider
              const AppDividerWidget(
                color: AppColors.gray03,
                height: AppDimensions.marginOrPadding60,
              ),

              // Ad publisher user
              if (viewModel.data.user != null)
                UserInfoWidget(
                  isCurrentUser: isCurrentUserAd,
                  userInfo: viewModel.data.user!,
                  currentUserId: currentUser?.id ?? -1,
                  isLoading: isLoadingAdDetailsViewModel,
                ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding24,
              ),

              // Ad description title
              AppSkeletonizerWidget(
                isLoading: isLoadingAdDetailsViewModel,
                child: AppTextWidget(
                  context.localization.description,
                  fontSize: AppDimensions.fontSize24,
                ),
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding24,
              ),

              // Ad description
              AppSkeletonizerWidget(
                isLoading: isLoadingAdDetailsViewModel,
                child: const AdDetailsAdDescriptionView(),
              ),

              // Divider
              if (!isLoadingAdDetailsViewModel)
                const AppDividerWidget(
                  color: AppColors.gray03,
                  height: AppDimensions.marginOrPadding60,
                ),

              // Ad specs title
              if (!isLoadingAdDetailsViewModel)
                if (viewModel.data.specs.isNotNullOrEmpty)
                  AppTextWidget(
                    context.localization.specs,
                    fontSize: AppDimensions.fontSize24,
                  ),

              // Space
              if (!isLoadingAdDetailsViewModel)
                if (viewModel.data.specs.isNotNullOrEmpty)
                  const Gap(
                    AppDimensions.marginOrPadding24,
                  ),

              // Ad Specs
              if (!isLoadingAdDetailsViewModel)
                if (viewModel.data.specs.isNotNullOrEmpty)
                  AdSpecsView(
                    specs: viewModel.data.specs!,
                  ),

              // Divider
              if (!isLoadingAdDetailsViewModel)
                if (viewModel.data.specs.isNotNullOrEmpty)
                  const AppDividerWidget(
                    color: AppColors.gray03,
                    height: AppDimensions.marginOrPadding60,
                  ),

              // Ad address
              // AdDetailsAdAddressView(),

              // Divider
              // const AppDividerWidget(
              //   color: AppColors.gray03,
              //   height: AppDimensions.marginOrPadding60,
              // ),

              // Ad publisher user follow
              if (viewModel.data.user != null)
                UserInfoWidget(
                  isCurrentUser: isCurrentUserAd,
                  userInfo: viewModel.data.user!,
                  isWithBorder: false,
                  isWithGoToUserProfile: false,
                  isWithPostedAdCount: false,
                  isWithFollow: true,
                  isWithMemberSince: true,
                  isWithLastSeenAt: true,
                  currentUserId: currentUser?.id ?? -1,
                  isLoading: isLoadingAdDetailsViewModel,
                ),

              // Divider
              if (!isLoadingAdDetailsViewModel)
                const AppDividerWidget(
                  color: AppColors.gray03,
                  height: AppDimensions.marginOrPadding60,
                ),

              // Ad complaint
              if (!isLoadingAdDetailsViewModel) const AdDetailsAdComplaintView(),

              // Divider
              if (!isLoadingAdDetailsViewModel && viewModel.data.relevantAds.isNotNullOrEmpty)
                const AppDividerWidget(
                  color: AppColors.gray03,
                  height: AppDimensions.marginOrPadding60,
                ),

              // Might catch your interest you ads
              if (!isLoadingAdDetailsViewModel && viewModel.data.relevantAds.isNotNullOrEmpty)
                ProviderScope(
                  overrides: [
                    adsControllerProvider.overrideWith(
                      () => AdsController(),
                    ),
                    // adsAdsProvider.overrideWithValue(
                    //   viewModel.data.relevantAds,
                    // ),
                  ],
                  child: AdsView(
                    title: context.localization.adsThatMightCatchYourInterest,
                    ads: viewModel.data.relevantAds,
                  ),
                ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding24,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
