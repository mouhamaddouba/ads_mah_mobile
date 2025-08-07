import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';

class AppCircleWidget extends StatelessWidget {
  final double size;
  final Color? color;

  const AppCircleWidget({
    super.key,
    this.size = AppDimensions.dotSize05,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.dotSize05,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color ?? context.theme.colorScheme.primary,
      ),
    );
  }
}
