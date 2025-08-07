import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import 'app_text_widget.dart';

class AppErrorWidget extends StatelessWidget {
  final String message;

  const AppErrorWidget({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Message
            AppTextWidget(
              message,
              textStyle: context.theme.textTheme.titleLarge!.copyWith(
                color: AppColors.red01,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
