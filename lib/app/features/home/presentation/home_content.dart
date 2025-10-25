import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';

import 'widgets/views/home_app_bar_view.dart';
import 'widgets/views/home_categories_select_view.dart';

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