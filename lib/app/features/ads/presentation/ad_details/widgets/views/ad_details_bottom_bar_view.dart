import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdDetailsBottomBarView extends ConsumerWidget {
  const AdDetailsBottomBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppContainerWidget(
      shadowTop: true,
      height: AppDimensions.height70,
    );
  }
}