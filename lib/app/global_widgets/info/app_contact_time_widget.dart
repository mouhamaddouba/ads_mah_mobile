import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_days_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_time.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/providers/app_global_words_translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/constants/enums/date_time_type_enum.dart';
import '../app_text_widget.dart';

class AppContactTimeWidget extends HookConsumerWidget {
  final ContactTime contactTime;
  final bool isEnabled;
  final bool isFirst;
  final ValueChanged<ContactTime> onChanged;
  final void Function()? onDeleteTap;
  final bool isLabelsVisible;

  const AppContactTimeWidget({
    super.key,
    required this.contactTime,
    required this.isEnabled,
    this.isFirst = true,
    required this.onChanged,
    required this.onDeleteTap,
    this.isLabelsVisible = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final contactTimeState = useState<ContactTime>(
      contactTime,
    );

    final translatedDays = _getTranslatedDays(
      ref: ref,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Day label
        Expanded(
          child: AppLabelValueWidget(
            label: isFirst ? context.localization.day : '',
            valueWidget: AppDropDownWidget<String?>(
              isEnabled: isEnabled,
              value: contactTimeState.value.day,
              items: translatedDays,
              builder: (
                BuildContext context,
                int index,
              ) {
                return AppTextWidget(
                  ref.read(
                    appGlobalWordsTranslationProvider(
                      translatedDays[index],
                    ),
                  ),
                  textColor: isEnabled ? null : context.disabledColor,
                  isAutoSized: true,
                  withBackground: true,
                  backgroundVerticalPadding: AppDimensions.marginOrPadding10,
                );
              },
              selectedItem: AppTextWidget(
                ref.read(
                  appGlobalWordsTranslationProvider(
                    contactTimeState.value.day,
                  ),
                ),
                textColor: isEnabled ? null : context.disabledColor,
                withBackground: true,
                isAutoSized: true,
                backgroundVerticalPadding: AppDimensions.marginOrPadding08,
                suffix: AppIconWidget(
                  iconData: Icons.arrow_drop_down_rounded,
                  color: isEnabled ? null : context.disabledColor,
                ),
              ),
              onChanged: (
                String? value,
              ) {
                contactTimeState.value = contactTimeState.value.copyWith(
                  day: value,
                );

                onChanged(
                  contactTimeState.value,
                );
              },
            ),
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // From
        Expanded(
          child: AppLabelValueWidget(
            label: isFirst ? context.localization.from : '',
            valueWidget: AppDateTimePickWidget(
              dateTime: contactTimeState.value.from.timeStringToDateTime,
              withDate: false,
              isEnabled: isEnabled,
              canClear: isEnabled,
              onChange: (
                DateTime? dateTime,
              ) {
                contactTimeState.value = contactTimeState.value.copyWith(
                  from: _getTimeString(
                    dateTime: dateTime,
                  ),
                );

                onChanged(
                  contactTimeState.value,
                );
              },
            ),
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // To
        Expanded(
          child: AppLabelValueWidget(
            label: isFirst ? context.localization.to : '',
            valueWidget: AppDateTimePickWidget(
              dateTime: contactTimeState.value.to.timeStringToDateTime,
              withDate: false,
              isEnabled: isEnabled,
              canClear: isEnabled,
              onChange: (
                DateTime? dateTime,
              ) {
                contactTimeState.value = contactTimeState.value.copyWith(
                  to: _getTimeString(
                    dateTime: dateTime,
                  ),
                );

                onChanged(
                  contactTimeState.value,
                );
              },
            ),
          ),
        ),

        // Space
        if (onDeleteTap != null && isEnabled)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Delete icon
        if (onDeleteTap != null && isEnabled)
          Padding(
            padding: const EdgeInsets.only(
              bottom: AppDimensions.marginOrPadding10,
            ),
            child: AppIconWidget(
              iconData: Icons.delete_outline_rounded,
              color: AppColors.red01,
              onTap: () {
                onDeleteTap?.call();
              },
            ),
          ),
      ],
    );
  }

  List<String> _getTranslatedDays({
    required WidgetRef ref,
  }) {
    final translatedList = <String>[];

    AppDaysEnum.values.map(
      (element) {
        translatedList.add(
          element.key,
        );
      },
    ).toList();

    return translatedList;
  }

  String _getTimeString({
    required DateTime? dateTime,
  }) {
    return dateTime?.toString().toDate(
              formatType: DateTimeTypeEnum.timeFormat02,
              isUtc: false,
            ) ??
        '';
  }
}
