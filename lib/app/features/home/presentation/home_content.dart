import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'values/home_texts.dart';
import 'widgets/views/home_hero_header_view.dart';
import 'widgets/views/home_spotlight_view.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_controller.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../ads/presentation/ads/ads_view.dart';
import '../../categories/presentation/categories/categories_view.dart';
import 'providers/home_controller_provider.dart';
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

    final homeAds = ref.watch(
      homeControllerProvider.select(
        (value) => value.homeAds,
      ),
    );

    final isLoadingHomeAds = ref.watch(
      homeControllerProvider.select(
        (value) => value.isLoadingHomeAds,
      ),
    );

    final isGuest = ref.read(authServiceProvider).isGuest;
    final texts = HomeTexts.of(context);

    // Promoted ("special") ads for the spotlight carousel, without duplicates
    final seen = <int>{};
    final spotlightAds = [
      for (final list in homeAds)
        for (final ad in list)
          if ((ad.boosts ?? const []).any((b) => b.type == AdBoostTypeEnum.special) && seen.add(ad.id ?? -1)) ad,
    ];

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          homeControllerProvider.notifier,
        );
        await controller.refresh(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog<void>(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
      child: CustomScrollView(
        controller: scrollController,
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          // Folding greeting + search
          HomeHeroHeaderView(
            openDrawer: openDrawer,
            isGuest: isGuest,
          ),

          // Categories
          SliverToBoxAdapter(
            child: AppSettleIn(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 14),
                  _SectionTitle(text: texts.categories),
                  const SizedBox(height: 12),
                  const CategoriesView(),
                ],
              ),
            ),
          ),

          if (isLoadingHomeAds)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 80),
                child: Center(
                  child: AppProgressWidget(),
                ),
              ),
            ),

          if (!isLoadingHomeAds) ...[
            // Spotlight
            if (spotlightAds.isNotEmpty)
              SliverToBoxAdapter(
                child: AppSettleIn(
                  index: 1,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 26),
                    child: HomeSpotlightView(
                      ads: spotlightAds,
                    ),
                  ),
                ),
              ),

            // Sell card
            const SliverToBoxAdapter(
              child: AppSettleIn(
                index: 2,
                child: Padding(
                  padding: EdgeInsets.only(top: 26),
                  child: HomePostAnAdView(),
                ),
              ),
            ),

            // Latest ads by category
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 28, bottom: 4),
                child: _SectionTitle(text: texts.latest),
              ),
            ),

            SliverList.builder(
              itemCount: homeAds.length,
              itemBuilder: (context, index) {
                final adsList = homeAds[index];
                if (adsList.isEmpty) {
                  return const SizedBox.shrink();
                }

                final categoryTitle = adsList.first.category?.title ?? '';

                // Built lazily, so each shelf settles in as it scrolls into view
                return AppSettleIn(
                  offsetY: 26,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 16, top: 14, bottom: 10),
                    child: ProviderScope(
                      overrides: [
                        adsControllerProvider.overrideWith(
                          () => AdsController(),
                        ),
                      ],
                      child: AdsView(
                        title: categoryTitle,
                        categoryId: adsList.first.category?.id,
                        ads: adsList,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],

          // Room for the floating navigation bar
          const SliverToBoxAdapter(
            child: SizedBox(height: 120),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
