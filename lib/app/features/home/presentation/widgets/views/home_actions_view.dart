import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_notifications_widget.dart';
import 'package:flutter/material.dart';

class HomeActionsView extends StatelessWidget {
  const HomeActionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppNotificationsWidget(
      backgroundColor: AppColors.transparent,
      iconColor: context.theme.colorScheme.onPrimary,
      isFilled: false,
    );
  }
}
