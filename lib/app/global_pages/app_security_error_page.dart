import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/env/env_ui_configs.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../core/utils/app_security_utils.dart';
import '../global_widgets/future/app_future_data_widget.dart';

class AppSecurityErrorPage extends StatelessWidget {
  const AppSecurityErrorPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppFutureDataWidget(
      future: Future(
        () async {
          final securityValues = await AppSecurityUtils.checkSecurity();

          return Tuple2(
            securityValues.value1,
            securityValues.value2,
          );
        },
      ),
      builder: (context, data) {
        final isNotSafeDevice = data.value1;
        final isDeveloperModeEnabled = data.value2;

        final isNotSafeDeviceMessage = context.localization.isNotSafeDeviceMessage;
        final isDeveloperModeEnabledMessage = context.localization.isDeveloperModeEnabledMessage;

        var errorMessage = '';

        if (isNotSafeDevice) {
          errorMessage = isNotSafeDeviceMessage;
        }

        if (isDeveloperModeEnabled) {
          errorMessage += '\n\n$isDeveloperModeEnabledMessage';
        }

        return Scaffold(
          backgroundColor: context.theme.colorScheme.primary,
          body: Padding(
            padding: const EdgeInsets.all(
              AppDimensions.marginOrPadding16,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Spacer
                  const Spacer(),

                  // Icon
                  AppIconWidget(
                    iconData: Icons.security,
                    color: context.theme.colorScheme.onError,
                    size: AppDimensions.iconSize60,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding30,
                  ),

                  // Message
                  AppTextWidget(
                    errorMessage,
                    fontSize: AppDimensions.fontSize20,
                    textColor: context.theme.colorScheme.onError,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.start,
                  ),

                  // Spacer
                  const Spacer(),

                  // Support
                  if (EnvUiConfigs.supportLink.isNotEmpty)
                    AppTextWidget(
                      context.localization.contactUs,
                      textAlign: TextAlign.start,
                      textStyle: TextStyle(
                        fontSize: AppDimensions.fontSize20,
                        fontWeight: FontWeight.w500,
                        color: context.theme.colorScheme.onPrimary,
                        decoration: TextDecoration.underline,
                        decorationColor: context.theme.colorScheme.onPrimary,
                      ),
                      onTap: () {
                        AppLauncherUtils.launchInBrowser(
                          EnvUiConfigs.supportLink,
                        );
                      },
                    ),

                  // Spacer
                  const Spacer(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
