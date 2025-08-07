import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_date_sheet/choose_date_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_date_sheet/core/enum/date_types_enum.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_date_sheet/providers/date_types_translation_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'app_text_widget.dart';

class AppChooseDateWidget extends HookConsumerWidget {
  final String? initialDateType;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final void Function(
    String dateType,
    DateTime? startDate,
    DateTime? endDate,
  )? onChange;

  const AppChooseDateWidget({
    super.key,
    this.initialDateType,
    this.initialStartDate,
    this.initialEndDate,
    required this.onChange,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final dateTypeState = useState<String>(
      initialDateType ?? '',
    );
    final startDateState = useState<DateTime?>(
      initialStartDate,
    );
    final endDateState = useState<DateTime?>(
      initialEndDate,
    );

    final startDate = startDateState.value ?? DateTime.now();
    final startDateAfterFormat = startDate.toUtc().toString().toDate(
          formatType: DateTimeTypeEnum.dateFormat05,
        );

    final endDate = endDateState.value ?? DateTime.now();
    final endDateAfterFormat = endDate.toUtc().toString().toDate(
          formatType: DateTimeTypeEnum.dateFormat05,
        );

    final bool isDateTypeEmpty = dateTypeState.value.isEmpty;
    final bool isDay = dateTypeState.value == AppDatesEnum.today.key;
    final bool isrWeek = dateTypeState.value == AppDatesEnum.week.key;
    final bool isMonth = dateTypeState.value == AppDatesEnum.month.key;
    final bool isCustom = dateTypeState.value == AppDatesEnum.custom.key;
    final isDayOrWeekOrMonth = isDay || isrWeek || isMonth;

    return AppRippleWidget(
      onTap: () async {
        final result = await context.showAppModalBottomSheet(
          widget: ChooseDateSheetView(
            dateType: dateTypeState.value,
            startDate: startDate,
            endDate: endDate,
          ),
        );

        final resultNotNullCondition = result != null;

        if (resultNotNullCondition) {
          final dateType = result[AppRouterKeys.dateType];
          final startDate = result[AppRouterKeys.startDate];
          final endDate = result[AppRouterKeys.endDate];

          dateTypeState.value = dateType;
          startDateState.value = isDayOrWeekOrMonth ? null : startDate;
          endDateState.value = isDayOrWeekOrMonth ? null : endDate;

          onChange?.call(
            dateType,
            startDateState.value,
            endDateState.value,
          );
        }
      },
      child: Row(
        children: [
          if (isDateTypeEmpty)
            getText(
              context: context,
              ref: ref,
              text: context.localization.filterByDate,
            ),

          //
          if (isDayOrWeekOrMonth)
            getText(
              context: context,
              ref: ref,
              text: ref.watch(
                dateTypesTranslationProvider(
                  dateTypeState.value,
                ),
              ),
            ),

          //
          if (isCustom)
            AppTextWidget(
              '$startDateAfterFormat - ',
              isChip: true,
              withBackground: true,
              backgroundColor: context.theme.colorScheme.primary.applyOpacity(),
              children: [
                AppTextWidget(
                  endDateAfterFormat,
                ),
              ],
            )
        ],
      ),
    );
  }

  Widget getText({
    required BuildContext context,
    required WidgetRef ref,
    required String text,
  }) {
    return AppTextWidget(
      text,
      isChip: true,
      withBackground: true,
      backgroundColor: context.theme.colorScheme.primary.applyOpacity(),
    );
  }
}
