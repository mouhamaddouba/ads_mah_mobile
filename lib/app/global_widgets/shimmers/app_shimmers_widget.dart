import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:gap/gap.dart';

class AppShimmersWidget extends StatelessWidget {
  final int count;
  final Widget widget;
  final AppShimmersTypeEnum type;

  const AppShimmersWidget({
    super.key,
    required this.count,
    required this.widget,
    required this.type,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    if (type == AppShimmersTypeEnum.grid) {
      return MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: AppDimensions.marginOrPadding10,
        crossAxisSpacing: AppDimensions.marginOrPadding10,
        scrollDirection: Axis.vertical,
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        itemCount: count,
        padding: const EdgeInsetsDirectional.only(
          bottom: AppDimensions.marginOrPadding16,
        ),
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          return widget;
        },
      );
    }

    return ListView.separated(
      itemCount: count,
      scrollDirection: Axis.vertical,
      shrinkWrap: true,
      padding: const EdgeInsetsDirectional.only(
        bottom: AppDimensions.marginOrPadding16,
      ),
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        return widget;
      },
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

enum AppShimmersTypeEnum {
  list,
  grid,
}
