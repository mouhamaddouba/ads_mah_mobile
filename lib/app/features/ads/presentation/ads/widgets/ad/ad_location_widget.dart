import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AdLocationWidget extends StatelessWidget {
  final String? location;

  const AdLocationWidget({
    super.key,
    required this.location,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      location ?? '',
      maxLines: 2,
      textColor: AppColors.gray10,
    );
  }
}