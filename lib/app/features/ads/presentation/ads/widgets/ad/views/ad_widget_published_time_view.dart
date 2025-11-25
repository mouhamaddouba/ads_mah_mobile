import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AdWidgetPublishedTimeView extends StatelessWidget {
  final String? formattedPublishedAt;

  const AdWidgetPublishedTimeView({
    super.key,
    required this.formattedPublishedAt,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      formattedPublishedAt ?? '',
      maxLines: 1,
      fontSize: AppDimensions.fontSize14,
      textColor: AppColors.gray09,
    );
  }
}