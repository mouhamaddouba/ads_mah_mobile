import 'dart:math';

import 'package:ads_mah_mobile/app/global_widgets/app_circle_widget.dart';
import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';

class AppMenuIconWidget extends StatelessWidget {
  final void Function()? onTap;
  final bool isHorizontal;

  const AppMenuIconWidget({
    super.key,
    this.onTap,
    this.isHorizontal = true,
  });

  @override
  Widget build(BuildContext context) {
    final dotsWidgets = [
      // Circle
      const AppCircleWidget(),

      // Space
      const SizedBox(
        width: AppDimensions.marginOrPadding02,
        height: AppDimensions.marginOrPadding02,
      ),

      // Circle
      const AppCircleWidget(),

      // Space
      const SizedBox(
        width: AppDimensions.marginOrPadding02,
        height: AppDimensions.marginOrPadding02,
      ),

      // Circle
      const AppCircleWidget(),
    ];

    return InkWell(
      onTap: onTap,
      child: Transform.rotate(
        angle: isHorizontal ? 0 * pi / 180 : 90 * pi / 180,
        child: Row(
          children: dotsWidgets,
        ),
      ),
    );
  }
}
