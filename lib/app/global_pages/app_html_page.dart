import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_html_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../core/values/app_dimensions.dart';
import '../global_widgets/app_text_widget.dart';
import 'app_base_page.dart';

class AppHtmlPage extends StatelessWidget {
  final String title;
  final String html;

  const AppHtmlPage({
    super.key,
    required this.title,
    required this.html,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: Row(
        children: [
          // Back
          AppBackWidget(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Title
          AppTextWidget(
            title,
            // textColor: context.appBarColor,
            // fontSize: AppDimensions.appBarFontSize,
            // fontWeight: AppConstants.appBarFontWight,
            // textAlign: AppConstants.appBarTextAlign,
          ),
        ],
      ),
      content: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: AppDimensions.marginOrPadding16,
        ),
        child: AppHtmlWidget(
          html: html,
        ),
      ),
      withHorizontalPadding: true,
    );
  }
}