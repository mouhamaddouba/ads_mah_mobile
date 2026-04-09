import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/providers/chat_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/themes/providers/is_dark_mode_provider.dart';

class AppChatWidget extends ConsumerWidget {
  final Color? backgroundColor;
  final Color? iconColor;

  const AppChatWidget({
    super.key,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDark = ref.watch(
      isDarkModeProvider,
    );

    final totalUnreadCount = ref.watch(
      chatControllerProvider.select(
        (value) => value.totalUnreadCount,
      ),
    );

    final iconWidget = AppIconWidget(
      iconData: Icons.message_outlined,
      color: iconColor ?? (isDark ? context.theme.colorScheme.primary : context.theme.colorScheme.secondary),
    );

    return AppRippleWidget(
      onTap: () async {
        final controller = ref.read(
          dashboardControllerProvider.notifier,
        );
        controller.toMessages();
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
        child: totalUnreadCount == 0
            ? iconWidget
            : Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  iconWidget,
                  PositionedDirectional(
                    top: AppDimensions.marginOrPadding04,
                    end: AppDimensions.marginOrPadding04,
                    child: _buildBadge(
                      totalUnreadCount,
                      context,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildBadge(
    int count,
    BuildContext context,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding04,
        vertical: AppDimensions.marginOrPadding01,
      ),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.primary, // Vibrant red matching drawer
        borderRadius: BorderRadius.circular(
          AppDimensions.radius16,
        ),
        border: Border.all(
          color: Colors.white,
          width: 1.5,
        ),
      ),
      child: AppTextWidget(
        count > 99 ? '99+' : count.toString(),
        textColor: Colors.white,
        fontSize: 10,
        fontWeight: FontWeight.bold,
        isAutoSized: true,
      ),
    );
  }
}
