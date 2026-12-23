import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:flutter/material.dart';

import '../ads_filter_header_widget.dart';
import 'ads_filter_ad_price_range_view.dart';
import 'ads_filter_ad_type_view.dart';
import 'ads_filter_address_view.dart';
import 'ads_filter_all_filter_options_selected_category_specs_view.dart';
import 'ads_filter_category_view.dart';
import 'ads_filter_clear_view.dart';
import 'ads_filter_sort_type_view.dart';
import 'ads_filter_submit_view.dart';

/// Root page of the filter sheet: a title with reset, the sections as soft paper cards that
/// settle in one after the other, and the show results button resting at the bottom.
class AdsFilterAllFilterOptionsView extends StatelessWidget {
  const AdsFilterAllFilterOptionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;

    final sections = <Widget>[
      const AdsFilterCategoryView(),
      const AdsFilterAllFilterOptionsSelectedCategorySpecsView(),
      const AdsFilterAdTypeView(),
      const AdsFilterAdPriceRangeView(),
      const AdsFilterSortTypeView(),
      const _AddressSection(),
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.localization.filterOptions,
                  style: TextStyle(fontSize: 20, height: 1.3, fontWeight: FontWeight.w800, color: scheme.onSurface),
                ),
              ),
              const AdsFilterClearView(),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
            physics: const BouncingScrollPhysics(),
            itemCount: sections.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) => AppSettleIn(
              index: index,
              offsetY: 16,
              child: index == 1
                  ? sections[index]
                  : Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
                      ),
                      child: sections[index],
                    ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 12 + MediaQuery.paddingOf(context).bottom),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            border: Border(top: BorderSide(color: scheme.onSurface.withValues(alpha: 0.06))),
          ),
          child: const AdsFilterSubmitView(),
        ),
      ],
    );
  }
}

class _AddressSection extends StatelessWidget {
  const _AddressSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdsFilterHeaderWidget(
          title: context.localization.address,
          icon: Icons.place_outlined,
        ),
        const SizedBox(height: 4),
        const AdsFilterAddressView(),
      ],
    );
  }
}
