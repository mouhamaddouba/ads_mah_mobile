import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/notifications/providers/notifications_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/themes/providers/is_dark_mode_provider.dart';
import '../core/values/app_colors.dart';
import '../features/notifications/providers/notifications_count_provider.dart';
import 'app_badge_widget.dart';
import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppNotificationsWidget extends ConsumerWidget {
  final Color? backgroundColor;
  final Color? iconColor;
  final bool isFilled;

  const AppNotificationsWidget({
    super.key,
    this.backgroundColor,
    this.iconColor,
    this.isFilled = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDark = ref.watch(
      isDarkModeProvider,
    );

    final notificationsCount = ref.watch(
      notificationsCountProvider,
    );

    final iconWidget = AppIconWidget(
      iconData: isFilled ? Icons.notifications_rounded : Icons.notifications_none_rounded,
      color: iconColor ??
          (isDark ? context.theme.colorScheme.primary : context.theme.colorScheme.secondary),
    );

    return AppRippleWidget(
      onTap: () async {
        toNotificationsPage(
          context: context,
          ref: ref,
        );
      },
      child: Ink(
        decoration: BoxDecoration(
          color: backgroundColor ?? context.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
        ),
        height: AppDimensions.height40,
        width: AppDimensions.width40,
        child: notificationsCount == 0
            ? iconWidget
            : _getBadgeWidget(
                context: context,
                ref: ref,
                child: iconWidget,
                notificationsCount: notificationsCount,
              ),
      ),
    );
  }

  Widget _getBadgeWidget({
    required BuildContext context,
    required WidgetRef ref,
    required Widget child,
    required int notificationsCount,
  }) {
    return AppBadgeWidget(
      badgeContent: AppTextWidget(
        notificationsCount.toString(),
        fontSize: AppDimensions.fontSize09,
        textColor: AppColors.white01,
        isAutoSized: true,
      ),
      child: child,
      onTap: () {
        toNotificationsPage(
          context: context,
          ref: ref,
        );
      },
    );
  }

  void toNotificationsPage({
    required BuildContext context,
    required WidgetRef ref,
  }) {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    if (isGuest) {
      context.pushNamed(
        AppRouterEnum.login.name,
      );

      return;
    }

    final notificationsService = ref.read(
      notificationsServiceProvider,
    );
    notificationsService.clear();

    context.pushNamed(
      AppRouterEnum.notifications.name,
    );
  }
}