import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/favorite_ads_controller_provider.dart';
import '../../providers/favorite_ads_tab_view_selected_view_provider.dart';
import 'favorite_ads_tab_view_tab_bar_view.dart';

class FavoriteAdsTabView extends ConsumerWidget {
  const FavoriteAdsTabView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      favoriteAdsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final favoriteAdsTabViewSelectedView = ref.watch(
      favoriteAdsTabViewSelectedViewProvider,
    );

    return Column(
      children: [
        // Tab bar
        const FavoriteAdsTabViewTabBarView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // View
        AppSkeletonizerWidget(
          isLoading: isLoading,
          child: favoriteAdsTabViewSelectedView,
        ),
      ],
    );
  }
}