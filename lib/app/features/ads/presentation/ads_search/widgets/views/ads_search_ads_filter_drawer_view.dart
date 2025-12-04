import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../../../ads_filter/ads_filter_view.dart';

class AdsSearchAdsFilterDrawerView extends StatelessWidget {
  const AdsSearchAdsFilterDrawerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Drawer(
      elevation: 0,
      backgroundColor: context.theme.colorScheme.surface,
      child: const AdsFilterView(),
    );
  }
}