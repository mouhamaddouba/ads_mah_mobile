import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/generic/date_time_picker_sheet/providers/date_time_picker_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_time_picker_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import 'core/enum/date_time_enum.dart';

class DateTimePickerSheetContent extends ConsumerWidget {
  const DateTimePickerSheetContent({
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

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding20,
        ),

        // Date & Time

        state.pickMode == DateTimeEnum.date && state.withDate
            ?
            // Date
            Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    // With main padding = 26
                    horizontal: AppDimensions.zero,
                  ),
                  child: SfDateRangePicker(
                    initialDisplayDate: state.initialValue,
                    initialSelectedDate: state.initialValue,
                    onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                      // Hint: DateRangePickerSelectionMode.single
                      final dateTime = args.value as DateTime;
                      controller.changeCurrentDateTime(
                        date: dateTime.toUtc(),
                      );
                    },
                    selectionMode: DateRangePickerSelectionMode.single,
                    allowViewNavigation: true,
                    enablePastDates: true,
                    showTodayButton: false,
                    showNavigationArrow: true,
                    headerStyle: DateRangePickerHeaderStyle(
                      textStyle: TextStyle(
                        fontFamily: AppFonts.defaultFont,
                      ),
                      textAlign: TextAlign.center,
                      backgroundColor: context.theme.scaffoldBackgroundColor,
                    ),
                    navigationMode: DateRangePickerNavigationMode.snap,
                    backgroundColor: context.theme.scaffoldBackgroundColor,
                    selectionColor: context.theme.colorScheme.primary,
                    todayHighlightColor: context.theme.colorScheme.primary,
                    selectionTextStyle: const TextStyle(
                      fontFamily: AppFonts.defaultFont,
                      color: AppColors.white01,
                    ),
                    rangeTextStyle: TextStyle(
                      fontFamily: AppFonts.defaultFont,
                    ),
                    yearCellStyle: DateRangePickerYearCellStyle(
                      todayTextStyle: TextStyle(
                        fontFamily: AppFonts.defaultFont,
                      ),
                      textStyle: TextStyle(
                        fontFamily: AppFonts.defaultFont,
                      ),
                      disabledDatesTextStyle: TextStyle(
                        fontFamily: AppFonts.defaultFont,
                      ),
                    ),
                    monthCellStyle: DateRangePickerMonthCellStyle(
                      textStyle: TextStyle(
                        fontFamily: AppFonts.defaultFont,
                      ),
                      weekendTextStyle: TextStyle(
                        fontFamily: AppFonts.defaultFont,
                      ),
                    ),
                    monthViewSettings: DateRangePickerMonthViewSettings(
                      viewHeaderStyle: DateRangePickerViewHeaderStyle(
                        textStyle: TextStyle(
                          fontFamily: AppFonts.defaultFont,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            :
            // Time
            Expanded(
                child: AppTimePickerWidget(
                  initialTime: state.currentTime,
                  onTimeChange: (TimeOfDay time) {
                    controller.changeCurrentDateTime(
                      time: time,
                    );
                  },
                ),
              ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppTextWidget(
              state.currentDateTime.toUtc().toString().toDate(
                    formatType: DateTimeTypeEnum.dateTimeFormat06,
                  ),
              fontSize: AppDimensions.fontSize16,
              textAlign: TextAlign.left,
              fontWeight: FontWeight.w500,
              textColor: context.theme.textTheme.titleMedium!.color,
            ),
          ],
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding20,
        ),

        // Ok
        AppButtonWidget(
          isGradient: true,
          text: context.localization.save,
          onPressed: () {
            context.pop(
              {
                AppRouterKeys.dateTime: state.currentDateTime,
              },
            );
          },
        ),

        Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
