import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../features/generic/date_time_picker_sheet/core/enum/date_time_enum.dart';
import '../features/generic/date_time_picker_sheet/date_time_picker_sheet_view.dart';
import '../routing/app_router_keys.dart';

class AppDateTimePickWidget extends HookWidget {
  final DateTimeEnum pickMode;
  final DateTime? dateTime;
  final void Function(
    DateTime? dateTime,
  )? onChange;
  final DateTimeTypeEnum? formatType;
  final bool withDate;
  final bool withTime;
  final bool isEnabled;
  final bool canClear;
  final Color? textColor;
  final IconData? prefixIcon;

  const AppDateTimePickWidget({
    super.key,
    this.pickMode = DateTimeEnum.date,
    required this.dateTime,
    required this.onChange,
    this.formatType,
    this.withDate = true,
    this.withTime = true,
    this.isEnabled = true,
    this.canClear = true,
    this.textColor,
    this.prefixIcon,
  }) : assert(
          withDate || withTime,
        );

  @override
  Widget build(
    BuildContext context,
  ) {
    final dateTimeState = useState<DateTime?>(
      dateTime,
    );

    final formattedDate = dateTimeState.value?.toUtc().toString().toDate(
          formatType: _getFormatType(),
        );

    final text = formattedDate ?? '';

    return AppTextWidget(
      text,
      textColor: isEnabled ? (textColor ?? context.theme.textTheme.bodyLarge!.color) : context.disabledColor,
      textAlign: TextAlign.start,
      isAutoSized: true,
      withBackground: true,
      backgroundColor: AppColors.fillingSecondary,
      prefix: prefixIcon == null
          ? null
          : Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding08,
              ),
              child: AppIconWidget(
                iconData: prefixIcon!,
                size: AppDimensions.fontSize20,
                color: isEnabled ? null : context.disabledColor,
              ),
            ),
      suffix: dateTimeState.value == null || !canClear
          ? SizedBox.shrink()
          : AppIconWidget(
              iconData: Icons.clear,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
              onTap: !isEnabled
                  ? null
                  : () {
                      dateTimeState.value = null;

                      onChange?.call(
                        dateTimeState.value,
                      );
                    },
            ),
      onWidgetTap: !isEnabled
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                widget: DateTimePickerSheetView(
                  pickMode: pickMode,
                  initialValue: dateTimeState.value,
                  withDate: withDate,
                  withTime: withTime,
                ),
              );

              final resultNotNullCondition = result != null;

              if (resultNotNullCondition) {
                final selectedDateTime = result[AppRouterKeys.dateTime];

                dateTimeState.value = selectedDateTime;

                onChange?.call(
                  dateTimeState.value,
                );
              }
            },
    );
  }

  DateTimeTypeEnum _getFormatType() {
    if (formatType != null) {
      return formatType!;
    }

    if (withDate && !withTime) {
      return DateTimeTypeEnum.dateFormat06;
    }

    if (!withDate && withTime) {
      return DateTimeTypeEnum.timeFormat02;
    }

    return DateTimeTypeEnum.dateTimeFormat06;
  }
}