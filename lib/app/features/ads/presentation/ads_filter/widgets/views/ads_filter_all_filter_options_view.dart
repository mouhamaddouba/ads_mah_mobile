import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'ads_filter_ad_price_range_view.dart';
import 'ads_filter_ad_type_view.dart';
import 'ads_filter_all_filter_options_selected_category_specs_view.dart';
import 'ads_filter_category_view.dart';
import 'ads_filter_clear_view.dart';
import 'ads_filter_address_view.dart';
import 'ads_filter_sort_type_view.dart';
import 'ads_filter_submit_view.dart';

class AdsFilterAllFilterOptionsView extends StatelessWidget {
  const AdsFilterAllFilterOptionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding10,
      ),
      child: ListView(
        children: [
          // Title
          AppTextWidget(
            context.localization.filterOptions,
            fontWeight: FontWeight.w800,
            textAlign: TextAlign.center,
          ),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Ad type
          const AdsFilterAdTypeView(),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Sort type
          const AdsFilterSortTypeView(),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Price range
          const AdsFilterAdPriceRangeView(),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Category
          const AdsFilterCategoryView(),

          // Selected category specs
          const AdsFilterAllFilterOptionsSelectedCategorySpecsView(),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Address
          const AdsFilterAddressView(),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Controls
          const Row(
            children: [
              // Clear
              Expanded(
                flex: 1,
                child: AdsFilterClearView(),
              ),

              Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Submit
              Expanded(
                flex: 2,
                child: AdsFilterSubmitView(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
