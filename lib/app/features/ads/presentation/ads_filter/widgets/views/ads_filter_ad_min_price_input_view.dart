import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/ads_filter_selected_ad_min_price_filter_hook.dart';
import '../../providers/ads_filter_controller_provider.dart';

class AdsFilterAdMinPriceInputView extends HookConsumerWidget {
  const AdsFilterAdMinPriceInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedAdMinPriceFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedAdMinPriceFilter,
      ),
    );

    final isSelectedAdMinPriceFilterValid = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.isSelectedAdMinPriceFilterValid,
      ),
    );

    final selectedAdMinPriceFilterTextEditingController = useAdsFilterSelectedAdMinPriceFilter(
      ref: ref,
      initialText: selectedAdMinPriceFilter,
    );

    final isSelectedAdMinPriceFilterEmpty = selectedAdMinPriceFilterTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.minimumPrice,
      valueWidget: Row(
        children: [
          // Text field
          Expanded(
            child: AppTextFieldWidget(
              text: selectedAdMinPriceFilter,
              textController: selectedAdMinPriceFilterTextEditingController,
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
              ),
              textAlign: TextAlign.start,
              prefixIconData: Icons.payments_outlined,
              hintText: ' ',
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Currency
          AppTextWidget(
            context.localization.sp,
          ),
        ],
      ),
      description: isSelectedAdMinPriceFilterEmpty
          ? null
          : isSelectedAdMinPriceFilterValid
              ? null
              : context.localization.invalidPrice,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}