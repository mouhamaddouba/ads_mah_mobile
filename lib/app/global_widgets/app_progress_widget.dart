import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import '../core/motion/app_orbit_loader.dart';

import '../core/values/app_dimensions.dart';

class AppProgressWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final Color? color;
  final double size;
  final double lineWidth;

  const AppProgressWidget({
    super.key,
    this.padding = const EdgeInsets.all(
      AppDimensions.marginOrPadding02,
    ),
    this.color,
    this.size = AppDimensions.spinSize40,
    this.lineWidth = AppDimensions.thickness02,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding: padding,
      child: AppOrbitLoader(
        color: color ?? context.theme.colorScheme.primary,
        size: size,
      ),
    );
  }
}
