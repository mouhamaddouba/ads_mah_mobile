import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AdTitleWidget extends StatelessWidget {
  final String? title;

  const AdTitleWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      title ?? '',
      maxLines: 2,
      fontWeight: FontWeight.w800,
    );
  }
}