import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../favorite_ads_hint_widget.dart';
import 'favorite_ads_favorited_ads_ads_list_view.dart';

class FavoriteAdsFavoritedAdsView extends StatelessWidget {
  const FavoriteAdsFavoritedAdsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FavoriteAdsHintWidget(
          text: context.localization.ifAnAdIsNoLongerActiveItWillAutomaticallyDisappearFromYourFavorites,
        ),
        const SizedBox(height: 16),
        const FavoriteAdsFavoritedAdsAdsListView(),
      ],
    );
  }
}
