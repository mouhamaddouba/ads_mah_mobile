import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_chat_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_notifications_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../dashboard/presentation/providers/dashboard_controller_provider.dart';

class HomeActionsView extends ConsumerWidget {
  final void Function()? onSearchTap;

  const HomeActionsView({
    super.key,
    this.onSearchTap,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Chat
        AppIconWidget(
          iconData: Icons.search,
          color: context.theme.colorScheme.onPrimary,
          onTap: onSearchTap ?? () async {
            final controller = ref.read(
              dashboardControllerProvider.notifier,
            );
            controller.toAdsSearch();
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding04,
        ),

        // Notifications
        AppNotificationsWidget(
          backgroundColor: AppColors.transparent,
          iconColor: context.theme.colorScheme.onPrimary,
          isFilled: false,
        ),
      ],
    );
  }
}
