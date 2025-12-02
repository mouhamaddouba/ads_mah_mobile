import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';

import 'widgets/views/ads_search_ads_list_view.dart';

class AdsSearchContent extends StatelessWidget {
  const AdsSearchContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: ListView(
        children: [
          // Ads list
          const AdsSearchAdsListView(),
        ],
      ),
    );
  }
}