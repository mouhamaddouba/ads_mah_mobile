import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_country_code_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../app_text_widget.dart';

class AppPhoneNumberInfoWidget extends HookWidget {
  final PhoneNumberInfo phoneNumberInfo;
  final bool isEnabled;
  final ValueChanged<PhoneNumberInfo> onChanged;
  final void Function()? onDeleteTap;
  final String? labelText;

  const AppPhoneNumberInfoWidget({
    super.key,
    required this.phoneNumberInfo,
    required this.isEnabled,
    required this.onChanged,
    this.onDeleteTap,
    this.labelText,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final phoneNumberInfoState = useState<PhoneNumberInfo>(
      phoneNumberInfo,
    );

    final phoneNumberController = useTextEditingController(
      text: phoneNumberInfoState.value.phoneNumber,
    );

    useEffect(
      () {
        if (phoneNumberInfoState.value.phoneNumber != phoneNumberInfo.phoneNumber) {
          phoneNumberInfoState.value = phoneNumberInfo;
          phoneNumberController.text = phoneNumberInfo.phoneNumber;
        }

        return () {};
      },
      [
        phoneNumberInfo,
      ],
    );

    useEffect(
      () {
        if (phoneNumberInfoState.value.phoneNumber != phoneNumberInfoState.value.phoneNumber) {
          phoneNumberInfoState.value = phoneNumberInfo;
        }

        void phoneNumberListener() {
          if (phoneNumberInfoState.value.phoneNumber != phoneNumberController.text) {
            phoneNumberInfoState.value = phoneNumberInfoState.value.copyWith(
              phoneNumber: phoneNumberController.text,
            );

            onChanged(
              phoneNumberInfoState.value,
            );
          }
        }

        phoneNumberController.addListener(
          phoneNumberListener,
        );

        return () {
          phoneNumberController.removeListener(
            phoneNumberListener,
          );
        };
      },
      [
        phoneNumberController,
      ],
    );

    return AppLabelValueWidget(
      label: labelText ?? '',
      valueWidget: AppTextFieldWidget(
        text: phoneNumberInfoState.value.phoneNumber,
        textController: phoneNumberController,
        textAlign: TextAlign.start,
        hintText: null,
        isEnabled: isEnabled,
        keyboardType: TextInputType.number,
        prefixIcon: AppDropDownWidget<AppCountryCodeEnum>(
          value: _getSelectedItem(
            countriesCodes: AppCountryCodeEnum.values,
            countryCode: phoneNumberInfoState.value.countryCode,
          ),
          items: AppCountryCodeEnum.values,
          builder: (
            BuildContext context,
            int index,
          ) {
            final appCountryCodeEnum = AppCountryCodeEnum.values[index];

            return AppTextWidget(
              _displayedText(
                appCountryCodeEnum: _getSelectedItem(
                  countriesCodes: AppCountryCodeEnum.values,
                  countryCode: appCountryCodeEnum.code,
                ),
              ),
              textColor: isEnabled ? null : context.disabledColor,
              fontSize: context.theme.textTheme.bodyLarge!.fontSize!,
              withBackground: true,
              prefix: AppIconWidget(
                iconPath: appCountryCodeEnum.iconPath,
                ignoreColor: true,
              ),
            );
          },
          selectedItem: SizedBox(
            width: AppDimensions.width120,
            child: AppTextWidget(
              _displayedText(
                appCountryCodeEnum: _getSelectedItem(
                  countriesCodes: AppCountryCodeEnum.values,
                  countryCode: phoneNumberInfoState.value.countryCode,
                ),
              ),
              textColor: isEnabled ? null : context.disabledColor,
              fontSize: context.theme.textTheme.bodyLarge!.fontSize!,
              withBackground: true,
              backgroundVerticalPadding: AppDimensions.marginOrPadding08,
              prefix: AppIconWidget(
                iconPath: AppCountryCodeEnum.fromCode(
                  code: phoneNumberInfoState.value.countryCode,
                ).iconPath,
                ignoreColor: true,
              ),
              suffix: AppIconWidget(
                iconData: Icons.arrow_drop_down_rounded,
                color: isEnabled ? null : context.disabledColor,
              ),
            ),
          ),
          onChanged: (
            AppCountryCodeEnum? value,
          ) {
            phoneNumberInfoState.value = phoneNumberInfoState.value.copyWith(
              countryCode: value?.code ?? '',
            );

            onChanged(
              phoneNumberInfoState.value,
            );
          },
        ),
        suffixIcon: onDeleteTap != null && isEnabled
            ? AppIconWidget(
                iconData: Icons.delete_outline_rounded,
                color: AppColors.red01,
                onTap: () {
                  onDeleteTap!();
                },
              )
            : null,
      ),
    );
  }

  AppCountryCodeEnum _getSelectedItem({
    required List<AppCountryCodeEnum> countriesCodes,
    required String countryCode,
  }) {
    final result = countriesCodes.firstWhereOrNull(
      (element) => element.code == countryCode,
    );

    if (result == null) {
      return countriesCodes[0];
    }

    return result;
  }

  String _displayedText({
    required AppCountryCodeEnum appCountryCodeEnum,
  }) =>
      appCountryCodeEnum.toText;
}
