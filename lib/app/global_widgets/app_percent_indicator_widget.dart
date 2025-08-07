import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../core/values/app_dimensions.dart';

class AppPercentIndicatorWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final double percent;
  final Color? color;
  final double radius;
  final double lineWidth;
  final double fontSize;

  const AppPercentIndicatorWidget({
    super.key,
    this.padding = const EdgeInsets.all(
      AppDimensions.marginOrPadding01,
    ),
    required this.percent,
    this.color,
    this.radius = AppDimensions.radius10,
    this.lineWidth = AppDimensions.thickness02,
    this.fontSize = AppDimensions.fontSize09,
  });

  @override
  Widget build(BuildContext context) {
    final percentString = (percent * 100).toStringAsFixed(
      1,
    );

    return Padding(
      padding: padding,
      child: CircularPercentIndicator(
        radius: radius,
        lineWidth: lineWidth,
        percent: percent,
        center: AppTextWidget(
          percentString,
          // '$percentString %',
          textColor: context.theme.textTheme.displaySmall!.color,
          fontSize: fontSize,
          fontWeight: FontWeight.w400,
        ),
        progressColor: color ?? context.theme.colorScheme.primary,
      ),
    );
  }
}
