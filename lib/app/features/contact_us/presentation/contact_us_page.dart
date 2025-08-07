import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';

import 'contact_us_content.dart';
import 'widgets/views/contact_us_app_bar_view.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBasePage(
      appBar: ContactUsAppBarView(),
      content: ContactUsContent(),
      withHorizontalPadding: true,
    );
  }
}
