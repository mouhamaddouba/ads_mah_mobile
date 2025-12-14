import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/my_ads_controller_provider.dart';
import '../../providers/my_ads_tab_view_selected_view_provider.dart';
import 'my_ads_tab_view_tab_bar_view.dart';

class MyAdsTabView extends ConsumerWidget {
  const MyAdsTabView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAds = ref.watch(
      myAdsControllerProvider.select(
        (value) => value.isLoadingAds,
      ),
    );

    final myAdsTabViewSelectedView = ref.watch(
      myAdsTabViewSelectedViewProvider,
    );

    return Column(
      children: [
        // Tab bar
        const MyAdsTabViewTabBarView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // View
        AppSkeletonizerWidget(
          isLoading: isLoadingAds,
          child: myAdsTabViewSelectedView,
        ),
      ],
    );
  }
}