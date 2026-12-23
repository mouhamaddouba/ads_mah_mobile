import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';

import '../../../ads_search/values/search_texts.dart';
import 'favorite_ads_tab_view_tab_bar_view.dart';

/// Header of the favorites tab: a large title and the saved / following switch under it.
class FavoriteAdsAppBarView extends StatelessWidget {
  const FavoriteAdsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final canPop = ModalRoute.of(context)?.canPop ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            if (canPop) ...[
              const AppBackWidget(),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: Text(
                SearchTexts.of(context).favorites,
                style: TextStyle(fontSize: 28, height: 1.25, fontWeight: FontWeight.w800, color: scheme.onSurface),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const FavoriteAdsTabViewTabBarView(),
      ],
    );
  }
}
