import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AdWidgetTitleView extends StatelessWidget {
  final String? title;

  const AdWidgetTitleView({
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