import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';

class AppOverlayWidget extends StatelessWidget {
  final Gradient gradient;
  final double width;
  final double height;
  final double radius;

  const AppOverlayWidget({
    super.key,
    this.gradient = AppColors.linearGradientBlackTop,
    this.width = double.infinity,
    this.height = double.infinity,
    this.radius = AppDimensions.radius08,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(
          radius,
        ),
      ),
    );
  }
}