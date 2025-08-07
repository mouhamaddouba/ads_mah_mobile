import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppSearchWidget extends ConsumerWidget {
  final Color? backgroundColor;
  final Color? iconColor;
  final bool isFilled;
  final void Function()? onTap;

  const AppSearchWidget({
    super.key,
    this.backgroundColor,
    this.iconColor,
    this.isFilled = false,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDark = ref.watch(
      isDarkModeProvider,
    );

    return AppRippleWidget(
      onTap: () async {
        onTap?.call();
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
        child: AppIconWidget(
          iconData: Icons.search,
          color: iconColor ?? (isDark ? context.theme.colorScheme.primary : context.theme.colorScheme.secondary),
        ),
      ),
    );
  }
}
