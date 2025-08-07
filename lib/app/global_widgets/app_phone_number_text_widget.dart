import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

import '../core/utils/app_launcher_utils.dart';

class AppPhoneNumberTextWidget extends StatelessWidget {
  final PhoneNumberInfo phoneNumberInfo;

  const AppPhoneNumberTextWidget({
    super.key,
    required this.phoneNumberInfo,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppLabelValueWidget(
      isVertical: false,
      label: context.localization.phoneNumber,
      valueWidget: AppTextWidget(
        '${phoneNumberInfo.countryCode} ${phoneNumberInfo.phoneNumber}',
        fontWeight: FontWeight.w500,
        textDirection: phoneNumberInfo.countryCode.textDirection,
        textColor: context.theme.textTheme.headlineSmall!.color,
        isUnderlineShown: true,
        onTap: () {
          AppLauncherUtils.launchPhone(
            '${phoneNumberInfo.countryCode}${phoneNumberInfo.phoneNumber}',
          );
        },
      ),
    );
  }
}
