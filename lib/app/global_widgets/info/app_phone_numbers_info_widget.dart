import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../core/values/constants/enums/app_country_code_enum.dart';
import 'app_phone_number_info_widget.dart'; // Import the existing `AppPhoneNumberInfoWidget`.

class AppPhoneNumbersInfoWidget extends HookWidget {
  final List<PhoneNumberInfo> phoneNumbers;
  final bool isEnabled;
  final ValueChanged<List<PhoneNumberInfo>> onChanged;

  const AppPhoneNumbersInfoWidget({
    super.key,
    required this.phoneNumbers,
    required this.isEnabled,
    required this.onChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final phoneNumbersState = useState<List<PhoneNumberInfo>>(
      phoneNumbers.isNotEmpty
          ? phoneNumbers
          : [
              PhoneNumberInfo.defaultObj(),
            ],
    );

    useEffect(
      () {
        phoneNumbersState.value = phoneNumbers.isNotEmpty
            ? phoneNumbers
            : [
                PhoneNumberInfo.defaultObj(),
              ];

        return () {};
      },
      [
        phoneNumbers,
      ],
    );

    return SizedBox(
      width: double.infinity,
      child: AppLabelValueWidget(
        label: context.localization.phoneNumber,
        valueWidget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int index = 0; index < phoneNumbersState.value.length; index++)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: AppDimensions.marginOrPadding10,
                ),
                child: AppPhoneNumberInfoWidget(
                  phoneNumberInfo: phoneNumbersState.value[index],
                  isEnabled: isEnabled,
                  labelText: null,
                  onChanged: (
                    PhoneNumberInfo updatedInfo,
                  ) {
                    final updatedPhoneNumbers = [
                      ...phoneNumbersState.value,
                    ];

                    updatedPhoneNumbers[index] = updatedInfo;

                    phoneNumbersState.value = updatedPhoneNumbers;

                    onChanged(
                      phoneNumbersState.value,
                    );
                  },
                  onDeleteTap:
                      // phoneNumbersState.value.length == 1
                      //     ? null
                      //     :
                      () {
                    // if (phoneNumbersState.value.length == 1) {
                    //   return;
                    // }

                    final updatedPhoneNumbers = [
                      ...phoneNumbersState.value,
                    ];

                    updatedPhoneNumbers.removeAt(
                      index,
                    );

                    phoneNumbersState.value = [
                      ...updatedPhoneNumbers,
                    ];

                    onChanged(
                      phoneNumbersState.value,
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
                        final updatedPhoneNumbers = [
                          ...phoneNumbersState.value,
                        ];

                        updatedPhoneNumbers.add(
                          PhoneNumberInfo(
                            phoneNumber: '',
                            countryCode: AppCountryCodeEnum.syria.code,
                          ),
                        );

                        phoneNumbersState.value = [
                          ...updatedPhoneNumbers,
                        ];

                        onChanged(
                          phoneNumbersState.value,
                        );
                      },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
