import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/constants/ads_constants.dart';
import '../../../hooks/publish_ad_description_hook.dart';

class PublishAdStep05DescriptionInputView extends HookConsumerWidget {
  const PublishAdStep05DescriptionInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final description = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.description!,
      ),
    );

    final descriptionTextEditingController = usePublishAdDescription(
      ref: ref,
      initialText: description,
    );

    final isDescriptionValid = ref.read(
      publishAdControllerProvider.select(
        (value) => value.ad.isDescriptionValid,
      ),
    );

    final isDescriptionEmpty = descriptionTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.classifiedAdDescription,
      valueWidget: AppTextFieldWidget(
        text: description,
        textController: descriptionTextEditingController,
        maxLength: AdsConstants.adDescriptionMaxLength,
        minLines: 5,
        maxLines: 5,
        keyboardType: TextInputType.multiline,
        textAlign: TextAlign.start,
        prefixIconData: Icons.description_rounded,
        hintText: ' ',
      ),
      description: isDescriptionEmpty
          ? null
          : isDescriptionValid
              ? null
              : context.localization.invalidDescription,
      descriptionColor: context.theme.colorScheme.error,
      isRequired: true,
    );
  }
}