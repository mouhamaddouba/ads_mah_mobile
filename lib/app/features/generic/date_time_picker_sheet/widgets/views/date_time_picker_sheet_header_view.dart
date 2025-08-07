import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/date_time_enum.dart';
import '../../providers/date_time_picker_sheet_controller_provider.dart';

class DateTimePickerSheetHeaderView extends ConsumerWidget {
  const DateTimePickerSheetHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final controller = ref.read(
      dateTimePickerSheetControllerProvider.notifier,
    );
    var state = ref.watch(
      dateTimePickerSheetControllerProvider,
    );

    final title = state.withTime && state.withDate
        ? context.localization.dateTime
        : state.withTime
            ? context.localization.time
            : context.localization.date;

    // Title - Actions
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        // With main padding = 26
        horizontal: AppDimensions.zero,
      ),
      width: double.infinity,
      child: Row(
        children: [
          // Title
          Expanded(
            child: AppTextWidget(
              title,
              fontSize: AppDimensions.fontSize18,
              textAlign: TextAlign.start,
              fontWeight: FontWeight.w500,
              textColor: context.theme.textTheme.titleMedium!.color,
            ),
          ),

          // Time
          if (state.withTime)
            AppIconWidget(
              iconData: Icons.access_time_outlined,
              color: state.pickMode == DateTimeEnum.time ? context.theme.colorScheme.primary : AppColors.gray02,
              onTap: () {
                controller.updatePickMode(
                  pickMode: DateTimeEnum.time,
                );
              },
            ),

          // Space
          if (state.withTime && state.withDate)
            Gap(
              AppDimensions.marginOrPadding10,
            ),

          // Date
          if (state.withDate)
            AppIconWidget(
              iconData: Icons.date_range_outlined,
              color: state.pickMode == DateTimeEnum.date ? context.theme.colorScheme.primary : AppColors.gray02,
              onTap: () {
                controller.updatePickMode(
                  pickMode: DateTimeEnum.date,
                );
              },
            ),
        ],
      ),
    );
  }
}
