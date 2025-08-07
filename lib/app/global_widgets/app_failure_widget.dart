import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

class AppFailureWidget extends StatelessWidget {
  final String message;

  const AppFailureWidget({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(
          AppDimensions.marginOrPadding20,
        ),
        child: AppTextWidget(
          message,
          fontSize: AppDimensions.fontSize16,
          textColor: AppColors.errorLight,
        ),
      ),
    );
  }
}
