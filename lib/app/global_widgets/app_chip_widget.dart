import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_ripple_widget.dart';

class AppChipWidget extends StatelessWidget {
  final Widget icon;
  final Widget text;
  final double height;
  final double? radius;
  final Color color;
  final double horizontalPadding;
  final void Function()? onTap;

  const AppChipWidget({
    super.key,
    required this.icon,
    required this.text,
    this.height = AppDimensions.iconSize24,
    this.color = AppColors.gray03,
    this.radius,
    this.horizontalPadding = AppDimensions.marginOrPadding10,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppRippleWidget(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          radius ?? height,
        ),
        child: Container(
          height: height,
          color: color,
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  icon,

                  // Space
                  const SizedBox(
                    width: AppDimensions.marginOrPadding06,
                  ),

                  text,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
