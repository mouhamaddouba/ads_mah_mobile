import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../ads/core/values/enums/ad_status_enum.dart';
import '../../ads/presentation/ads/ads_view.dart';
import '../../ads/presentation/ads/providers/ads_category_id_provider.dart';
import '../../ads/presentation/ads/providers/ads_status_provider.dart';
import '../../categories/presentation/categories_view.dart';
import 'widgets/views/home_app_bar_view.dart';

class HomeContent extends HookWidget {
  final void Function() openDrawer;

  const HomeContent({
    super.key,
    required this.openDrawer,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scrollController = useScrollController();

    return CustomScrollView(
      controller: scrollController,
      slivers: [
        // AppBar
        HomeAppBarView(
          openDrawer: openDrawer,
          scrollController: scrollController,
        ),

        // Space
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding16,
          ),
        ),

        // Temporary button for create ad
        SliverToBoxAdapter(
          child: AppButtonWidget(
            onPressed: () {
              context.pushNamed('publishAd');
            },
            text: 'Publish ad test button',
            isGradient: false,
          ),
        ),

        // Space temp
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding50,
          ),
        ),

        // Categories
        SliverToBoxAdapter(
          child: AppContainerWidget(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Best categories title
                AppTextWidget(
                  context.localization.bestCategories,
                  fontSize: AppDimensions.fontSize26,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                // Categories list
                const CategoriesView(),
              ],
            ),
          ),
        ),

        // Space
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding24,
          ),
        ),

        // Ads
        SliverToBoxAdapter(
          child: AppContainerWidget(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Latest ads title
                AppTextWidget(
                  context.localization.latestAds,
                  fontSize: AppDimensions.fontSize26,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                // Ads list (temp) (will make 3 here)
                ProviderScope(
                  overrides: [
                    adsCategoryIdProvider.overrideWithValue(
                      5, // which categories??
                    ),
                    adsStatusProvider.overrideWithValue(
                      AdStatusEnum.published,
                    ),
                  ],
                  child: const AdsView(),
                ),
              ],
            ),
          ),
        ),

        // Space temp
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding300,
          ),
        ),

        // Categories
        // SliverToBoxAdapter(
        //   child: HomeCategoriesSelectView(),
        // ),

        // Space
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding20,
          ),
        ),
      ],
    );
  }
}