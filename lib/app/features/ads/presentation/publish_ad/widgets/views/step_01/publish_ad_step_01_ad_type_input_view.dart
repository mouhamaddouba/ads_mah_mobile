import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep01AdTypeInputView extends HookConsumerWidget {
  const PublishAdStep01AdTypeInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final leafCategory = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.leafCategory,
      ),
    );

    final adType = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.type,
      ),
    );

    final bool isLeafCategory = leafCategory != null;

    return AppLabelValueWidget(
      label: context.localization.adType,
      valueWidget: AppCustomDropDownWidget<AdTypeEnum>(
        isEditingMode: isLeafCategory,
        values: AdTypeEnum.values,
        initialValue: AdTypeEnum.values.first,
        valuesTitles: [
          context.localization.supply,
          context.localization.demand,
        ],
        onChanged: (
          AdTypeEnum value,
        ) {
          final controller = ref.read(
            publishAdControllerProvider.notifier,
          );
          final ad = ref
              .read(
                publishAdControllerProvider,
              )
              .ad;
          controller.updateAd(
            ad: ad.copyWith(
              type: value,
            ),
          );
        },
      ),
      description: isLeafCategory
          ? adType == AdTypeEnum.supply
              ? '${context.localization.youHave} ${leafCategory.title} ${context.localization.forSaleOrRent}'
              : '${context.localization.youAreLookingFor} ${leafCategory.title}'
          : '',
      descriptionColor: AppColors.blue01,
      isRequired: true,
    );
  }
}