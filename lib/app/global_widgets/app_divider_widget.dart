import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';

class AppDividerWidget extends StatelessWidget {
  final double? height;
  final Color color;
  final double? indent;
  final double? endIndent;
  final double thickness;
  final double top;
  final double bottom;

  const AppDividerWidget({
    super.key,
    this.height = AppDimensions.zero,
    this.color = AppColors.gray05,
    this.indent,
    this.endIndent,
    this.thickness = AppDimensions.thickness01,
    // this.top = AppDimensions.marginOrPadding06,
    // this.bottom = AppDimensions.marginOrPadding06,
    this.top = AppDimensions.zero,
    this.bottom = AppDimensions.zero,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    // Divider
    return Divider(
      height: height,
      color: color,
      indent: indent,
      endIndent: endIndent,
      thickness: thickness,
    ).addMargin(
      top: top,
      bottom: bottom,
    );
  }
}