import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_controller.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../ads/presentation/ads/ads_view.dart';
import '../../categories/presentation/categories/categories_view.dart';
import 'providers/home_controller_provider.dart';
import 'widgets/views/home_app_bar_view.dart';
import 'widgets/views/home_post_an_ad_view.dart';

class HomeContent extends HookConsumerWidget {
  final void Function() openDrawer;

  const HomeContent({
    super.key,
    required this.openDrawer,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scrollController = useScrollController();

    final categoryIdToCategoryTitle = ref.watch(
      homeControllerProvider.select(
        (value) => value.categoryIdToCategoryTitle,
      ),
    );

    final isLoadingCategoryIdToTitle = ref.watch(
      homeControllerProvider.select(
        (value) => value.isLoadingCategoryIdToTitle,
      ),
    );

    if (isLoadingCategoryIdToTitle) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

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

        // Post an ad
        SliverToBoxAdapter(
          child: HomePostAnAdView(),
        ),

        // Space
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding16,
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
                  fontSize: AppDimensions.fontSize24,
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
            AppDimensions.marginOrPadding16,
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
                  fontSize: AppDimensions.fontSize24,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding24,
                ),

                ...categoryIdToCategoryTitle.entries.map(
                  (
                    MapEntry<int, String> categoryIdToTitle,
                  ) {
                    return ProviderScope(
                      overrides: [
                        adsControllerProvider.overrideWith(
                          () => AdsController(),
                        ),
                      ],
                      child: AdsView(
                        title: categoryIdToTitle.value,
                        isWithGoToSearch: false,
                        categoryId: categoryIdToTitle.key,
                      ).addMargin(
                        bottom: AppDimensions.marginOrPadding24,
                      ),
                    );
                  },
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