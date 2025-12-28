import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_widget_view_model_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_widget_variation_enum.dart';
import '../../providers/ad_widget_variation_provider.dart';

class AdTimestampWidget extends ConsumerWidget {
  const AdTimestampWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final ad = viewModel.data;
    final formattedCreatedAt = ad.formattedCreatedAt;
    final formattedPublishedAt = ad.formattedPublishedAt;

    final widgetVariation = ref.watch(
      adWidgetVariationProvider,
    );

    return AppTextWidget(
      widgetVariation == AdWidgetVariationEnum.manage
          ? formattedCreatedAt == null
              ? ''
              : '${context.localization.wasCreatedAt} ${formattedCreatedAt!}'
          : formattedPublishedAt == null
              ? ''
              : formattedPublishedAt!,
      maxLines: 2,
      fontSize: AppDimensions.fontSize14,
      textColor: AppColors.gray10,
    );
  }
}