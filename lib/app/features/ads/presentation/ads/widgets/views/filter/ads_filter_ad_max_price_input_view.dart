import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/ads_selected_ad_max_price_filter_hook.dart';

class AdsFilterAdMaxPriceInputView extends HookConsumerWidget {
  const AdsFilterAdMaxPriceInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedAdMaxPriceFilter = ref.watch(
      adsControllerProvider.select(
        (value) => value.selectedAdMaxPriceFilter,
      ),
    );

    final isSelectedAdMaxPriceFilterValid = ref.watch(
      adsControllerProvider.select(
        (value) => value.isSelectedAdMaxPriceFilterValid,
      ),
    );

    final selectedAdMaxPriceFilterTextEditingController = useAdsSelectedAdMaxPriceFilter(
      ref: ref,
      initialText: selectedAdMaxPriceFilter,
    );

    final isSelectedAdMaxPriceFilterEmpty = selectedAdMaxPriceFilterTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.maximumPrice,
      valueWidget: Row(
        children: [
          // Text field
          Expanded(
            child: AppTextFieldWidget(
              text: selectedAdMaxPriceFilter,
              textController: selectedAdMaxPriceFilterTextEditingController,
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
      description: isSelectedAdMaxPriceFilterEmpty
          ? null
          : isSelectedAdMaxPriceFilterValid
              ? null
              : context.localization.invalidPrice,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}