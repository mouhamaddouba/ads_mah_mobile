import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AppListViewWidget extends StatelessWidget {
  final int itemCount;
  final Axis scrollDirection;
  final Widget Function(
    BuildContext context,
    int index,
  ) itemBuilder;
  final ScrollPhysics? physics;

  const AppListViewWidget({
    super.key,
    required this.itemCount,
    this.scrollDirection = Axis.vertical,
    required this.itemBuilder,
    this.physics,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ListView.separated(
      itemCount: itemCount,
      scrollDirection: scrollDirection,
      padding: const EdgeInsetsDirectional.only(
        bottom: AppDimensions.marginOrPadding16,
      ),
      physics: physics,
      itemBuilder: itemBuilder,
      separatorBuilder: (
        BuildContext context,
        int index,
      ) {
        return const Gap(
          AppDimensions.marginOrPadding10,
        );
      },
    );
  }
}
