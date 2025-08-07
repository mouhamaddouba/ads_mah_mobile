import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/users_item.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';

import '../core/utils/app_launcher_utils.dart';
import '../core/values/app_dimensions.dart';
import 'app_label_value_widget.dart';
import 'app_text_widget.dart';

class AppUserWidget extends StatelessWidget {
  final String title;
  final UsersItem? user;

  const AppUserWidget({
    super.key,
    required this.title,
    required this.user,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final nickName = user?.nickName ?? AppConstants.dashToken;
    final phoneNumber = user?.phoneNumber ?? AppConstants.dashToken;
    final email = user?.email ?? AppConstants.dashToken;

    return AppContainerWidget(
      child: AppLabelValueWidget(
        label: title,
        labelTextColor: context.theme.colorScheme.primary,
        labelFontSize: context.theme.textTheme.titleMedium?.fontSize,
        labelFontWeight: context.theme.textTheme.titleMedium?.fontWeight,
        valueWidget: Column(
          children: [
            // Nick Name
            AppLabelValueWidget(
              isVertical: false,
              label: context.localization.name,
              value: nickName,
            ).addMargin(
              bottom: AppDimensions.marginOrPadding04,
            ),

            // Email
            AppLabelValueWidget(
              isVertical: false,
              label: context.localization.email,
              valueWidget: AppTextWidget(
                email,
                textDirection: email.textDirection,
                isUnderlineShown: email != AppConstants.dashToken ? true : false,
                onTap: () {
                  AppLauncherUtils.launchEmail(
                    email,
                  );
                },
              ),
            ).addMargin(
              bottom: AppDimensions.marginOrPadding04,
            ),

            // Phone number
            AppLabelValueWidget(
              isVertical: false,
              label: context.localization.phoneNumber,
              valueWidget: AppTextWidget(
                phoneNumber,
                textDirection: phoneNumber.textDirection,
                isUnderlineShown: phoneNumber != AppConstants.dashToken ? true : false,
                onTap: () {
                  AppLauncherUtils.launchPhone(
                    phoneNumber,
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
