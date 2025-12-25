import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

class AppHtmlWidget extends StatelessWidget {
  final String html;

  const AppHtmlWidget({
    super.key,
    required this.html,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return HtmlWidget(
      html,
      textStyle: TextStyle(
        fontFamily: AppFonts.family,
      ),
    );
  }
}