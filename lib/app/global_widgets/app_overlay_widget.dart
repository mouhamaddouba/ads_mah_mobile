import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';

class AppOverlayWidget extends StatelessWidget {
  final Gradient gradient;
  final double width;
  final double height;

  const AppOverlayWidget({
    super.key,
    this.gradient = AppColors.linearGradientBlackTop,
    this.width = double.infinity,
    this.height = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: gradient,
      ),
    );
  }
}
