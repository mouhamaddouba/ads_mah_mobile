import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_stars_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/review_sheet_controller_provider.dart';

class ReviewSheetRatingView extends ConsumerWidget {
  const ReviewSheetRatingView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppStarsWidget(
      reviewInfo: ReviewInfo.defaultObj(),
      itemSize: AppDimensions.iconSize36,
      itemCount: 5,
      isEnabled: true,
      withAverageRating: false,
      withRatingCount: false,
      onChanged: (
        double value,
      ) {
        final controller = ref.read(
          reviewSheetControllerProvider.notifier,
        );
        controller.updateRating(
          value: value,
        );
      },
    );
  }
}
