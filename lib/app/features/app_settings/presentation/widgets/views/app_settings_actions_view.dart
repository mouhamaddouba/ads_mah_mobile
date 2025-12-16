import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_notifications_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppSettingsActionsView extends ConsumerWidget {
  const AppSettingsActionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    return Row(
      children: [
        // To cart
        // AppToCartWidget(
        //   backgroundColor: context.theme.scaffoldBackgroundColor,
        //   isFilled: true,
        // ),

        // Space
        // Gap(
        //   AppDimensions.marginOrPadding10,
        // ),

        // Notifications
        AppNotificationsWidget(
          // backgroundColor: context.theme.scaffoldBackgroundColor,
          backgroundColor: AppColors.transparent,
          iconColor:
              isDarkMode ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.primary,
          isFilled: false,
        ),
      ],
    );
  }
}