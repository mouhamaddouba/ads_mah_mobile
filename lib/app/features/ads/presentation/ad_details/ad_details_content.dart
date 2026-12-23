import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ad_price_pulse/ad_price_pulse_view.dart';
import '../ad_price_pulse/models/ad_price_pulse.dart';
import '../ad_specs/ad_specs_controller.dart';
import '../ad_specs/ad_specs_view.dart';
import '../ad_specs/providers/ad_specs_controller_provider.dart';
import 'providers/ad_details_controller_provider.dart';
import 'widgets/views/ad_details_ad_address_chip_view.dart';
import 'widgets/views/ad_details_ad_boosts_view.dart';
import 'widgets/views/ad_details_ad_complaint_view.dart';
import 'widgets/views/ad_details_ad_description_view.dart';
import 'widgets/views/ad_details_ad_images_view.dart';
import 'widgets/views/ad_details_ad_price_view.dart';
import 'widgets/views/ad_details_ad_title_view.dart';
import 'widgets/views/ad_details_bottom_bar_view.dart';
import 'widgets/views/ad_details_manage_my_ad_view.dart';
import 'widgets/views/ad_details_relevant_ads_view.dart';
import 'widgets/views/ad_details_section_title_view.dart';
import 'widgets/views/ad_details_seller_view.dart';

/// Ad details: a stretchy cover header, then the ad on a sheet of paper that slides over it,
/// with a floating frosted action bar.
class AdDetailsContent extends HookConsumerWidget {
  static const _gutter = 20.0;

  const AdDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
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

    final scrollController = useScrollController();

    // No data
    if (isFailedLoading) {
      return const SizedBox.shrink();
    }

    final ad = viewModel.data;
    final isCurrentUserAd = ad.user?.id != null && ad.user?.id == currentUser?.id;
    final pulse = isLoading ? null : AdPricePulse.fromAd(ad);

    final media = MediaQuery.of(context);
    final topPadding = media.padding.top;
    final expandedHeight = topPadding + math.min(media.size.width * 0.92, 420.0);
    final collapseDistance = expandedHeight - (topPadding + AdDetailsHeaderDelegate.barHeight);

    // Sections of the sheet, staggered in once the ad has loaded
    var order = 0;
    Widget section(Widget child, {double top = 28}) {
      final index = order++;
      return Padding(
        padding: EdgeInsets.only(top: top),
        child: AppSettleIn(
          index: index,
          delay: const Duration(milliseconds: 60),
          child: child,
        ),
      );
    }

    Widget padded(Widget child) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: _gutter),
          child: child,
        );

    final List<Widget> sheet;
    if (isLoading) {
      sheet = [padded(const _SheetSkeleton())];
    } else {
      sheet = [
        padded(section(const AdDetailsAdTitleView(), top: 4)),
        padded(section(const AdDetailsAdPriceView(), top: 14)),
        if (ad.boosts.isNotNullOrEmpty) padded(section(const AdDetailsAdBoostsView(), top: 14)),
        padded(section(const AdDetailsAdAddressChipView(), top: 18)),
        if (isCurrentUserAd) padded(section(const AdDetailsManageMyAdView())),
        if (pulse != null) padded(section(AdPricePulseView(pulse: pulse))),
        if (ad.specs.isNotNullOrEmpty)
          padded(
            section(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AdDetailsSectionTitleView(
                    title: context.localization.specs,
                    icon: Icons.grid_view_rounded,
                  ),
                  const SizedBox(height: 12),
                  ProviderScope(
                    // Each ad details page gets its own specs state
                    overrides: [
                      adSpecsControllerProvider.overrideWith(
                        () => AdSpecsController(),
                      ),
                    ],
                    child: AdSpecsView(
                      key: ValueKey(ad.id),
                      specs: ad.specs!,
                    ),
                  ),
                ],
              ),
            ),
          ),
        padded(section(const AdDetailsAdDescriptionView())),
        if (ad.user != null)
          padded(
            section(
              AdDetailsSellerView(
                user: ad.user!,
                isCurrentUser: isCurrentUserAd,
                currentUserId: currentUser?.id,
              ),
            ),
          ),
        if (ad.relevantAds.isNotNullOrEmpty) section(AdDetailsRelevantAdsView(ads: ad.relevantAds!), top: 32),
        if (!isCurrentUserAd) padded(section(const AdDetailsAdComplaintView(), top: 18)),
      ];
    }

    return Stack(
      children: [
        CustomScrollView(
          controller: scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: AdDetailsHeaderDelegate(
                topPadding: topPadding,
                expandedHeight: expandedHeight,
              ),
            ),
            // One box, not a lazy list: sections keep their state (and don't replay their
            // entrance) when they scroll out of sight and back
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ...sheet,
                  SizedBox(height: 120 + media.padding.bottom),
                ],
              ),
            ),
          ],
        ),

        // Floating action bar rises in after the content
        if (!isLoading)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: AppSettleIn(
              delay: const Duration(milliseconds: 260),
              offsetY: 36,
              blur: 0,
              child: AdDetailsBottomBarView(
                scrollController: scrollController,
                priceRevealOffset: collapseDistance + 70,
              ),
            ),
          ),
      ],
    );
  }
}

/// Soft placeholder blocks while the ad loads, breathing gently.
class _SheetSkeleton extends HookWidget {
  const _SheetSkeleton();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final controller = useAnimationController(duration: const Duration(milliseconds: 1200));
    useEffect(
      () {
        controller.repeat(reverse: true);
        return null;
      },
      const [],
    );

    Widget bar(double widthFactor, double height, {double radius = 10}) => FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: widthFactor,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: scheme.onSurface.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
        );

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) => Opacity(opacity: 0.55 + 0.45 * controller.value, child: child),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          bar(0.32, 26, radius: 13),
          const SizedBox(height: 14),
          bar(0.86, 24),
          const SizedBox(height: 8),
          bar(0.6, 24),
          const SizedBox(height: 18),
          bar(0.5, 34),
          const SizedBox(height: 22),
          bar(1, 120, radius: 24),
          const SizedBox(height: 14),
          bar(1, 90, radius: 24),
        ],
      ),
    );
  }
}
