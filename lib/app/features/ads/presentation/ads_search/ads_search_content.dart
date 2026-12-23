import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_drifting_empty_state.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_search/providers/ads_search_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'extensions/ads_filter_data_chips_extension.dart';
import 'hooks/ads_search_scroll_controller_hook.dart';
import 'values/search_texts.dart';
import 'widgets/views/ads_search_ads_list_view.dart';

/// Results of the search tab: toolbar, chips and cards, a calm empty state when nothing
/// matches, and a small orbit while the next page loads.
class AdsSearchContent extends HookConsumerWidget {
  const AdsSearchContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = SearchTexts.of(context);

    final isLoadingFilteredAds = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.isLoadingFilteredAds,
      ),
    );

    final adsTotalCount = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsTotalCount,
      ),
    );

    final currentFetchedAdsCount = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.currentFetchedAdsCount,
      ),
    );

    final hasFilters = ref.watch(
      adsSearchControllerProvider.select(
        (value) =>
            !value.adsFilterData.isLoadingCategories &&
            (value.adsFilterData.activeChips(context.localization).isNotEmpty || (value.adsFilterData.selectedTitleFilter ?? '').isNotEmpty),
      ),
    );

    final scrollController = useAdsSearchScrollController(
      ref: ref,
    );

    final isEmpty = !isLoadingFilteredAds && adsTotalCount == 0;

    void clearAll() {
      final controller = ref.read(adsSearchControllerProvider.notifier);
      var data = ref.read(adsSearchControllerProvider).adsFilterData;
      for (final chip in data.activeChips(context.localization)) {
        data = chip.remove(data);
      }
      controller.updateAdsFilterData(data: data.copyWith(selectedTitleFilter: ''));
      controller.getAllFilteredAds(
        onSuccess: (String message) async {},
        onFailure: (String message, DialogTypeEnum dialogTypeEnum) async {},
      );
    }

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      children: [
        // Ads list
        const AdsSearchAdsListView(),

        AnimatedSwitcher(
          duration: AppMotion.slow,
          switchInCurve: AppMotion.emphasizedDecelerate,
          child: isEmpty
              ? Padding(
                  key: const ValueKey('empty'),
                  padding: const EdgeInsets.only(top: 36),
                  child: AppDriftingEmptyState(
                    icon: Icons.travel_explore_rounded,
                    title: texts.noResultsTitle,
                    message: texts.noResultsMessage,
                    action: hasFilters
                        ? AppPressable(
                            onTap: clearAll,
                            child: Container(
                              height: 44,
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: scheme.primary.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Text(
                                texts.clearFilters,
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: scheme.primary),
                              ),
                            ),
                          )
                        : null,
                  ),
                )
              : Padding(
                  key: const ValueKey('footer'),
                  padding: const EdgeInsets.only(top: 22),
                  child: Column(
                    children: [
                      if (isLoadingFilteredAds) const AppOrbitLoader(size: 28),
                      if (!isLoadingFilteredAds && adsTotalCount > 0)
                        Text(
                          texts.showing(currentFetchedAdsCount, adsTotalCount),
                          style: TextStyle(fontSize: 12.5, color: scheme.onSurface.withValues(alpha: 0.4)),
                        ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
