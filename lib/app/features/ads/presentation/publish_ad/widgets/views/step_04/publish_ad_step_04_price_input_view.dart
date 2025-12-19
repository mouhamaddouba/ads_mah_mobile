import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/publish_ad_price_hook.dart';

class PublishAdPriceInputView extends HookConsumerWidget {
  const PublishAdPriceInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final priceText = ref.watch(
          publishAdControllerProvider.select(
            (value) => value.ad.priceText,
          ),
        ) ??
        '';

    final priceTextEditingController = usePublishAdPrice(
      ref: ref,
      initialText: priceText,
    );

    final isGiveAway = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isGiveAway,
      ),
    );

    final isPriceValid = ref.read(
      publishAdControllerProvider.select(
        (value) => value.ad.isPriceValid,
      ),
    );

    // useEffect(
    //   () {
    //     AppFunctionUtils.delay(
    //       callback: () {
    //         if (priceText != priceTextEditingController.text) {
    //           priceTextEditingController.text = priceText;
    //         }
    //       },
    //     );
    //
    //     return;
    //   },
    //   [
    //     priceText,
    //   ],
    // );

    final isGiveAwayOrValidPrice = isGiveAway ? true : isPriceValid;
    final isPriceEmpty = priceTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.price,
      valueWidget: Row(
        children: [
          // Text field
          Expanded(
            child: AppTextFieldWidget(
              text: priceText,
              textController: priceTextEditingController,
              isEnabled: !isGiveAway,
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
      isRequired: true,
      description: isPriceEmpty
          ? null
          : isGiveAwayOrValidPrice
              ? null
              : context.localization.invalidPrice,
      descriptionColor: context.theme.colorScheme.error,
    );
  }
}