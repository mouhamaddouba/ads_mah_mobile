import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/enum/date_types_enum.dart';
import 'providers/choose_date_sheet_controller_provider.dart';
import 'widgets/view/choose_date_sheet_date_types_list_view.dart';
import 'widgets/view/choose_date_sheet_end_date_view.dart';
import 'widgets/view/choose_date_sheet_start_date_view.dart';
import 'widgets/view/choose_date_sheet_submit_view.dart';

class ChooseDateSheetContent extends ConsumerWidget {
  const ChooseDateSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Type
        ChooseDateSheetDateTypesListView(),

        // Dates
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final dateType = ref.watch(
              chooseDateSheetControllerProvider.select(
                (value) => value.dateType,
              ),
            );

            final isCustom = dateType == AppDatesEnum.custom.key;

            if (!isCustom) {
              return SizedBox.shrink();
            }

            return Row(
              children: [
                // Start date
                Expanded(
                  child: ChooseDateSheetStartDateView(),
                ),

                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // End date
                Expanded(
                  child: ChooseDateSheetEndDateView(),
                ),
              ],
            ).addMargin(
              top: AppDimensions.marginOrPadding10,
            );
          },
        ),

        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Submit
        ChooseDateSheetSubmitView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
