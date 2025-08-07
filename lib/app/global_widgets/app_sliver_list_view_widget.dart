import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AppSliverListViewWidget extends StatelessWidget {
  final int itemCount;
  final Widget Function(
    BuildContext context,
    int index,
  ) itemBuilder;

  const AppSliverListViewWidget({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (
              BuildContext context,
              int index,
            ) {
              return Column(
                children: [
                  itemBuilder(
                    context,
                    index,
                  ),

                  // Space
                  if (index < itemCount - 1)
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ), // Gap between items
                ],
              );
            },
            childCount: itemCount,
          ),
        ),
      ],
    );
  }
}
