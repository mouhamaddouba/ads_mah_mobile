import 'dart:ui';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_status_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_widget_variation_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_boost_enum.dart';
import '../../../../domain/entities/ad_boost.dart';
import '../../providers/ad_widget_is_with_boosts_tags_provider.dart';
import '../../providers/ad_widget_is_with_favorite_provider.dart';
import '../../providers/ad_widget_variation_provider.dart';
import '../../providers/ad_widget_view_model_provider.dart';
import '../../providers/ads_controller_provider.dart';
import 'ad_favorite_button_widget.dart';

class AdImageWidget extends ConsumerWidget {
  const AdImageWidget({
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

    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final widgetVariation = ref.watch(
      adWidgetVariationProvider,
    );

    final isWithFavorite = ref.watch(
      adWidgetIsWithFavoriteProvider,
    );

    final isWithBoostsTags = ref.watch(
      adWidgetIsWithBoostsTagsProvider,
    );

    final adImages = viewModel.data.images;
    final ad = viewModel.data;
    // Ads without photos get an illustrated cover instead of the generic placeholder
    final adFirstImageUri = adImages?.firstOrNull?.uri ?? 'cover:${ad.category?.parent?.id ?? ad.category?.id ?? 0}:${ad.id ?? 0}';
    final boosts = viewModel.data.boosts;
    final status = viewModel.data.status;

    final (double width, double height, double radius) = switch (widgetVariation) {
      AdWidgetVariationEnum.horizontal => (196.0, 232.0, 26.0),
      AdWidgetVariationEnum.vertical => (118.0, 132.0, 18.0),
      AdWidgetVariationEnum.manage => (125.0, 200.0, 18.0),
    };

    final imageWidget = AppImageWidget(
      path: adFirstImageUri,
      pathsToPreview: adImages?.map((e) => e.uri).nonNulls.toList() ?? [],
      width: width,
      height: height,
      fit: BoxFit.cover,
      disablePreview: true,
      isRounded: true,
      radius: radius,
    );

    final visibleBoosts = (boosts ?? const <AdBoost>[]).where((b) => b.type != AdBoostTypeEnum.special).toList();
    final isSpecial = (boosts ?? const <AdBoost>[]).any((b) => b.type == AdBoostTypeEnum.special);

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          // Image (drafts are washed out)
          Positioned.fill(
            child: status == AdStatusEnum.draft
                ? Opacity(
                    opacity: 0.35,
                    child: imageWidget,
                  )
                : imageWidget,
          ),

          // A thin saffron frame marks special ads
          if (isSpecial && isWithBoostsTags)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius),
                    border: Border.all(
                      color: context.theme.colorScheme.tertiary,
                      width: 2.2,
                    ),
                  ),
                ),
              ),
            ),

          PositionedDirectional(
            top: 8,
            start: 8,
            end: 8,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Boosts
                if (isWithBoostsTags && (visibleBoosts.isNotEmpty || isSpecial))
                  Expanded(
                    child: AppSkeletonizerWidget(
                      isLoading: isLoadingAdViewModels,
                      isIgnore: true,
                      child: Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: [
                          if (isSpecial)
                            _BoostChip(
                              label: context.localization.special,
                              color: context.theme.colorScheme.tertiary,
                              icon: Icons.auto_awesome_rounded,
                            ),
                          for (final boost in visibleBoosts)
                            _BoostChip(
                              label: switch (boost.type) {
                                AdBoostTypeEnum.special => context.localization.special,
                                AdBoostTypeEnum.prioritized => context.localization.prioritized,
                                AdBoostTypeEnum.urgent => context.localization.urgent,
                              },
                              color: switch (boost.type) {
                                AdBoostTypeEnum.special => context.theme.colorScheme.tertiary,
                                AdBoostTypeEnum.prioritized => context.theme.colorScheme.primary,
                                AdBoostTypeEnum.urgent => const Color(0xFFE2553F),
                              },
                              icon: switch (boost.type) {
                                AdBoostTypeEnum.special => Icons.auto_awesome_rounded,
                                AdBoostTypeEnum.prioritized => Icons.north_rounded,
                                AdBoostTypeEnum.urgent => Icons.bolt_rounded,
                              },
                            ),
                        ],
                      ),
                    ),
                  ),

                if (!(isWithBoostsTags && (visibleBoosts.isNotEmpty || isSpecial))) const Spacer(),

                // Favorite button
                if (isWithFavorite && widgetVariation != AdWidgetVariationEnum.manage)
                  const AdFavoriteButtonWidget().addMargin(
                    start: 6,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Small frosted pill with a colored dot and icon.
class _BoostChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;

  const _BoostChip({
    required this.label,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(6, 3, 8, 3),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.78),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: Icon(icon, size: 11, color: Colors.white),
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color.lerp(color, Colors.black, 0.35), height: 1.2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
