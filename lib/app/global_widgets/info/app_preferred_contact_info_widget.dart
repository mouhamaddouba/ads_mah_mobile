import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth_info/core/values/enums/auth_info_preferred_method_contact_info_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_time.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_contact_time_widget.dart';
import 'package:ads_mah_mobile/app/providers/app_global_words_translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../features/shared/domain/entities/info/preferred_contact_info.dart';

class AppPreferredContactInfoWidget extends HookConsumerWidget {
  final PreferredContactInfo? preferredContactInfo;
  final bool isEnabled;
  final ValueChanged<PreferredContactInfo?> onChanged;

  const AppPreferredContactInfoWidget({
    super.key,
    required this.preferredContactInfo,
    required this.isEnabled,
    required this.onChanged,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final suitableTimes = preferredContactInfo?.suitableTimes != null && preferredContactInfo!.suitableTimes.isNotEmpty
        ? preferredContactInfo!.suitableTimes
        : [
            ContactTime.defaultObj(),
          ];

    final updatedPreferredContactInfo = (preferredContactInfo ?? PreferredContactInfo.defaultObj()).copyWith(
      suitableTimes: suitableTimes,
    );

    final preferredContactInfoState = useState<PreferredContactInfo>(
      updatedPreferredContactInfo,
    );

    void updatePreferredContactInfo({
      List<ContactTime>? suitableTimes,
      String? method,
      String? value,
    }) {
      preferredContactInfoState.value = preferredContactInfoState.value.copyWith(
        suitableTimes: suitableTimes ?? preferredContactInfoState.value.suitableTimes,
        method: method ?? preferredContactInfoState.value.method,
        value: value ?? preferredContactInfoState.value.value,
      );

      onChanged(
        preferredContactInfoState.value,
      );
    }

    final valueController = useTextEditingController(
      text: preferredContactInfoState.value.value,
    );

    useEffect(
      () {
        void valueListener() {
          preferredContactInfoState.value = preferredContactInfoState.value.copyWith(
            value: valueController.text,
          );

          onChanged.call(
            preferredContactInfoState.value,
          );
        }

        valueController.addListener(
          valueListener,
        );

        return () {
          valueController.removeListener(
            valueListener,
          );
        };
      },
      [
        valueController,
      ],
    );

    final translatedValues = _getTranslatedValues(
      ref: ref,
    );

    final translatedMethod = ref.read(
      appGlobalWordsTranslationProvider(
        preferredContactInfoState.value.method,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Method
        AppLabelValueWidget(
          label: context.localization.contactMethod,
          valueWidget: AppDropDownWidget<String?>(
            value: translatedMethod,
            items: translatedValues,
            isEnabled: isEnabled,
            builder: (
              BuildContext context,
              int index,
            ) {
              return AppTextWidget(
                translatedValues[index],
                textColor: isEnabled ? null : context.disabledColor,
                withBackground: true,
                backgroundVerticalPadding: AppDimensions.marginOrPadding10,
              );
            },
            selectedItem: SizedBox(
              width: double.infinity,
              child: AppTextWidget(
                translatedMethod,
                textColor: isEnabled ? null : context.disabledColor,
                withBackground: true,
                backgroundVerticalPadding: AppDimensions.marginOrPadding08,
                suffix: AppIconWidget(
                  iconData: Icons.arrow_drop_down_rounded,
                  color: isEnabled ? null : context.disabledColor,
                ),
              ),
            ),
            onChanged: (
              String? value,
            ) {
              if (value != null) {
                final index = translatedValues.indexOf(
                  value,
                );
                final methodKeys = AuthInfoPreferredMethodContactInfoEnum.values;
                final key = methodKeys[index].key;

                updatePreferredContactInfo(
                  method: key,
                );
              }
            },
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Value
        AppLabelValueWidget(
          label: context.localization.value,
          valueWidget: AppTextFieldWidget(
            text: preferredContactInfoState.value.value,
            textController: valueController,
            textAlign: TextAlign.start,
            hintText: AppConstants.spaceText01,
            isEnabled: isEnabled,
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Suitable times labels
        AppLabelWidget(
          label: context.localization.suitableTimes,
        ),

        // Suitable times
        for (int index = 0; index < preferredContactInfoState.value.suitableTimes.length; index++)
          Padding(
            padding: const EdgeInsetsDirectional.only(
              bottom: AppDimensions.marginOrPadding10,
            ),
            child: AppContactTimeWidget(
              contactTime: preferredContactInfoState.value.suitableTimes[index],
              isEnabled: isEnabled,
              isFirst: index == 0,
              onChanged: (
                ContactTime contactTime,
              ) {
                final updatedSuitableTimes = [
                  ...preferredContactInfoState.value.suitableTimes,
                ];

                updatedSuitableTimes[index] = contactTime;

                updatePreferredContactInfo(
                  suitableTimes: updatedSuitableTimes,
                );
              },
              onDeleteTap:
                  // suitableTimesState.value.length == 1
                  //     ? null
                  //     :
                  () {
                // if (suitableTimesState.value.length == 1) {
                //   return;
                // }

                final updatedSuitableTimes = [
                  ...preferredContactInfoState.value.suitableTimes,
                ];

                updatedSuitableTimes.removeAt(
                  index,
                );

                updatePreferredContactInfo(
                  suitableTimes: updatedSuitableTimes,
                );
              },
            ),
          ),

        // Add
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: AppIconButtonWidget(
            iconData: Icons.add,
            color: isEnabled ? null : context.disabledColor,
            onTap: !isEnabled
                ? null
                : () {
                    final updatedSuitableTimes = [
                      ...preferredContactInfoState.value.suitableTimes,
                    ];

                    updatedSuitableTimes.add(
                      ContactTime.defaultObj(),
                    );

                    updatePreferredContactInfo(
                      suitableTimes: updatedSuitableTimes,
                    );
                  },
          ),
        ),
      ],
    );
  }

  List<String> _getTranslatedValues({
    required WidgetRef ref,
  }) {
    final translatedList = <String>[];

    AuthInfoPreferredMethodContactInfoEnum.values.map(
      (element) {
        translatedList.add(
          ref.read(
            appGlobalWordsTranslationProvider(
              element.key,
            ),
          ),
        );
      },
    ).toList();

    return translatedList;
  }
}
