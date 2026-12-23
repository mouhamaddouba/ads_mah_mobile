import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/favorite_ads_tab_view.dart';

class FavoriteAdsContent extends ConsumerWidget {
  const FavoriteAdsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      children: const [
        FavoriteAdsTabView(),
      ],
    );
  }
}
