import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads_search/extensions/ads_filter_data_chips_extension.dart';
import '../../../ads_search/providers/ads_search_controller_provider.dart';
import '../../../ads_search/values/search_texts.dart';
import '../../../ads_search/widgets/ads_search_filter_sheet.dart';
import '../../../ads_search/widgets/ads_search_sort_sheet.dart';
import '../../providers/ads_controller_provider.dart';
import '../ads_toolbar_pill_widget.dart';
import 'ads_search_input_view.dart';

/// Toolbar above a list of ads: the title search field when the list has one, and on the
/// search tab a filter pill (with the number of active filters) and a sort pill.
class AdsFilterAndTitleSearchView extends ConsumerWidget {
  const AdsFilterAndTitleSearchView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isWithAdTitleSearch = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithAdTitleSearch,
      ),
    );

    final isWithFilter = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithFilter,
      ),
    );

    if (!isWithFilter) {
      return isWithAdTitleSearch ? const AdsSearchInputView() : const SizedBox.shrink();
    }

    final texts = SearchTexts.of(context);
    final data = ref.watch(adsSearchControllerProvider.select((value) => value.adsFilterData));
    final activeCount = data.isLoadingCategories ? 0 : data.activeFiltersCount(context.localization);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isWithAdTitleSearch) ...[
          const AdsSearchInputView(),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            AdsToolbarPillWidget(
              key: const ValueKey('search-filter-button'),
              icon: Icons.tune_rounded,
              label: texts.filter,
              badge: activeCount,
              onTap: () => showAdsSearchFilterSheet(context: context, ref: ref),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: AdsToolbarPillWidget(
                icon: Icons.swap_vert_rounded,
                label: adsSortTypeTitle(context.localization, data.selectedAdSortTypeFilter),
                showChevron: true,
                onTap: () async {
                  final picked = await showAdsSortSheet(context: context, selected: data.selectedAdSortTypeFilter);
                  if (picked == null || picked == data.selectedAdSortTypeFilter) return;
                  final controller = ref.read(adsSearchControllerProvider.notifier);
                  controller.updateAdsFilterData(
                    data: ref.read(adsSearchControllerProvider).adsFilterData.copyWith(selectedAdSortTypeFilter: picked),
                  );
                  await controller.getAllFilteredAds(
                    onSuccess: (String message) async {},
                    onFailure: (String message, DialogTypeEnum dialogTypeEnum) async {},
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
