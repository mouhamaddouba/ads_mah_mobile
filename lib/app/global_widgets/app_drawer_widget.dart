import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';

class AppDrawerWidget extends StatelessWidget {
  final void Function() openDrawer;
  final Color? backgroundColor;
  final Color? color;

  const AppDrawerWidget({
    super.key,
    required this.openDrawer,
    this.backgroundColor,
    this.color,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SizedBox(
      height: AppDimensions.height40,
      width: AppDimensions.width40,
      child: Ink(
        decoration: BoxDecoration(
          color: backgroundColor ?? context.theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
        ),
        child: AppIconWidget(
          iconData: Icons.menu_rounded,
          color: color ?? context.theme.colorScheme.primary,
          withBackground: true,
          backgroundColor: backgroundColor ?? context.theme.scaffoldBackgroundColor,
          backgroundRadius: AppDimensions.radius08,
          backgroundSize: AppDimensions.iconSize24,
          onTap: () {
            openDrawer();
          },
        ),
      ),
    );
  }
}
