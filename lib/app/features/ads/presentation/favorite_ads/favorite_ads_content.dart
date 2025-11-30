import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';

import 'widgets/views/favorite_ads_tab_view.dart';

class FavoriteAdsContent extends StatelessWidget {
  const FavoriteAdsContent({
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
          // Tab view
          const FavoriteAdsTabView(),
        ],
      ),
    );
  }
}