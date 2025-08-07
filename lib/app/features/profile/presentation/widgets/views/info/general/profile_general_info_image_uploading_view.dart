import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_percent_indicator_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../providers/profile_controller_provider.dart';

class ProfileGeneralInfoImageUploadingView extends ConsumerWidget {
  const ProfileGeneralInfoImageUploadingView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final sentFromUploadingImage = ref.watch(
      profileControllerProvider.select(
        (value) => value.sentFromUploadingImage,
      ),
    );

    final totalFromUploadingImage = ref.watch(
      profileControllerProvider.select(
        (value) => value.totalFromUploadingImage,
      ),
    );

    final percent = totalFromUploadingImage > 0 ? sentFromUploadingImage / totalFromUploadingImage : 0.0;

    final percentText = '${(percent * 100).toStringAsFixed(1)}%';

    if (sentFromUploadingImage == totalFromUploadingImage) {
      return const AppProgressWidget(
        size: AppDimensions.spinSize150,
      );
    }

    return AppPercentIndicatorWidget(
      percent: percent,
      radius: AppDimensions.spinSize150 / 2,
      fontSize: AppDimensions.fontSize16,
      color: context.theme.textTheme.titleMedium!.color,
    );
  }
}
