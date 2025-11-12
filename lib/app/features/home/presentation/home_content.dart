import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import 'widgets/views/home_app_bar_view.dart';

class HomeContent extends HookWidget {
  final void Function() openDrawer;

  const HomeContent({
    super.key,
    required this.openDrawer,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scrollController = useScrollController();

    return CustomScrollView(
      controller: scrollController,
      slivers: [
        // AppBar
        HomeAppBarView(
          openDrawer: openDrawer,
          scrollController: scrollController,
        ),

        // Space
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding16,
          ),
        ),

        // Temporary button for create ad
        SliverToBoxAdapter(
          child: AppButtonWidget(
            onPressed: () {
              context.pushNamed('publishAd');
            },
            text: 'Publish ad test button',
            isGradient: false,
          ),
        ),

        // Categories
        // SliverToBoxAdapter(
        //   child: HomeCategoriesSelectView(),
        // ),

        // Space
        SliverToBoxAdapter(
          child: const Gap(
            AppDimensions.marginOrPadding20,
          ),
        ),
      ],
    );
  }
}