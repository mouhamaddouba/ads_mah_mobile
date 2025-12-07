import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_filter_controller_provider.dart';
import '../ads_filter_category_spec_options_header_widget.dart';
import '../ads_filter_quantitative_category_spec_value_input_widget.dart';

class AdsFilterQuantitativeCategorySpecOptionsView extends StatelessWidget {
  final QuantitativeCategorySpec spec;

  const AdsFilterQuantitativeCategorySpecOptionsView({
    super.key,
    required this.spec,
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
          // Header
          AdsFilterCategorySpecOptionsHeaderWidget(
            title: spec.title ?? context.localization.categorySpec,
          ),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding24,
          ),

          // Input
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final quantitativeCategorySpecIdToMinAndMaxValues = ref.watch(
                adsFilterControllerProvider.select(
                  (value) => value.data.quantitativeCategorySpecIdToMinAndMaxValues,
                ),
              );

              return Column(
                children: [
                  // Min value
                  AdsFilterQuantitativeCategorySpecValueInputWidget(
                    spec: spec,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding10,
                  ),

                  // Max value
                  AdsFilterQuantitativeCategorySpecValueInputWidget(
                    spec: spec,
                    isForMaxValue: true,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}