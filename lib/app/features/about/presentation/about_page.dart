import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';

import 'about_content.dart';
import 'widgets/views/about_app_bar_view.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: AboutAppBarView(),
      content: AboutContent(),
      backgroundColor: context.theme.colorScheme.surface,
      withHorizontalPadding: true,
    );
  }
}