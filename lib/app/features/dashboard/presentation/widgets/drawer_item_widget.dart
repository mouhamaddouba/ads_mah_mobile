import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/drawer_item.dart';

class DrawerItemWidget extends ConsumerWidget {
  final DrawerItem drawerItem;

  const DrawerItemWidget({
    super.key,
    required this.drawerItem,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDrawerExpanded = ref
        .watch(
          dashboardControllerProvider,
        )
        .isDrawerExpanded;

    return AppRippleWidget(
      onTap: () {
        Scaffold.of(
          context,
        ).closeDrawer();

        drawerItem.onTap();
      },
      highlightColor: context.theme.colorScheme.primary.applyOpacity(
        value: AppConstants.opacity_03,
      ),
      child: Padding(
        padding: const EdgeInsets.all(
          AppDimensions.marginOrPadding10,
        ),
        child: Row(
          children: [
            // Icon
            AppIconWidget(
              iconData: drawerItem.iconData,
              color: context.theme.colorScheme.primary,
              // size: AppDimensions.iconSize28,
            ),

            // Space
            if (isDrawerExpanded)
              const Gap(
                AppDimensions.marginOrPadding16,
              ),

            // Title
            if (isDrawerExpanded)
              Expanded(
                child: AppTextWidget(
                  drawerItem.title,
                ),
              ),

            // Badge
            if (isDrawerExpanded && drawerItem.badgeCount > 0)
              _buildBadge(
                context,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(
    BuildContext context,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding06,
        vertical: AppDimensions.marginOrPadding02,
      ),
      decoration: BoxDecoration(
        color: const Color(
          0xFFEF4444,
        ), // Vibrant red
        borderRadius: BorderRadius.circular(
          AppDimensions.radius16,
        ),
      ),
      child: AppTextWidget(
        drawerItem.badgeCount > 99 ? '99+' : drawerItem.badgeCount.toString(),
        textColor: Colors.white,
        fontSize: 10,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
