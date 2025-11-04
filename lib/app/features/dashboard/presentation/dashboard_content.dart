import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widgets/views/dashboard_pages_view.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Center(
      child: AppButtonWidget(
        onPressed: () {
          context.pushNamed('publishAd');
        },
        text: 'Publish ad test button',
        isGradient: false,
      ),
    );

    return const DashboardPagesView();
  }
}