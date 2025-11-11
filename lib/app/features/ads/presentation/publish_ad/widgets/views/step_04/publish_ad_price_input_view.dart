import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/step_04/publish_ad_price_hook.dart';

class PublishAdPriceInputView extends HookConsumerWidget {
  const PublishAdPriceInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final price = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.price,
      ),
    );

    final isPriceValid = ref.read(
      publishAdControllerProvider.select(
        (value) => value.ad.isPriceValid,
      ),
    );

    final isGiveAway = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.isGiveAway,
      ),
    );

    final priceTextEditingController = usePublishAdPrice(
      ref: ref,
      initialText: price.toString(),
    );

    final isGiveAwayOrValidPrice = isGiveAway ? true : isPriceValid;

    final isPriceEmpty = priceTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.price,
      valueWidget: AppTextFieldWidget(
        text: price.toString(),
        textController: priceTextEditingController,
        isEnabled: !isGiveAway,
        keyboardType: TextInputType.numberWithOptions(
          decimal: true,
        ),
        textAlign: TextAlign.start,
        prefixIconData: Icons.short_text_rounded,
        hintText: ' ',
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