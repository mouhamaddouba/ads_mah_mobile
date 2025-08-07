import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppGuestModeWidget extends StatelessWidget {
  const AppGuestModeWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppDimensions.marginOrPadding10,
        children: [
          // Icon
          AppIconWidget(
            iconData: Icons.lock_outline,
            size: AppDimensions.iconSize80,
            color: context.theme.hintColor,
          ),

          // Message
          AppTextWidget(
            context.localization.sorryThisPageIsNotAvailableForGuests,
            textColor: context.theme.hintColor,
            textAlign: TextAlign.center,
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w600,
          ),

          // Message
          AppTextWidget(
            context.localization.pleaseLogInOrCreateAnAccountToAccess,
            textAlign: TextAlign.center,
            textColor: context.theme.hintColor.applyOpacity(
              value: AppConstants.opacity_03,
            ),
            fontSize: AppDimensions.fontSize14,
          ),

          AppTextWidget(
            context.localization.login,
            textColor: context.theme.colorScheme.onPrimary,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
            isChip: true,
            withBackground: true,
            backgroundColor: context.theme.colorScheme.secondary,
            backgroundHorizontalPadding: AppDimensions.marginOrPadding30,
            onTap: () {
              context.goNamed(
                AppRouterEnum.login.name,
              );
            },
          ),
        ],
      ),
    );
  }
}
