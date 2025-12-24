import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/constants/ads_constants.dart';
import '../../../hooks/publish_ad_title_hook.dart';
import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep05TitleInputView extends HookConsumerWidget {
  const PublishAdStep05TitleInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final publishAdTitle = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.title!,
      ),
    );

    final publishAdTitleTextEditingController = usePublishAdTitle(
      ref: ref,
      initialText: publishAdTitle,
    );

    final isTitleValid = ref.read(
      publishAdControllerProvider.select(
        (value) => value.ad.isTitleValid,
      ),
    );

    final isTitleEmpty = publishAdTitleTextEditingController.text.isEmpty;

    return AppLabelValueWidget(
      label: context.localization.classifiedAdTitle,
      valueWidget: AppTextFieldWidget(
        text: publishAdTitle,
        textController: publishAdTitleTextEditingController,
        // isEnabled: !isSavingUserAccountInformation,
        maxLength: AdsConstants.adTitleMaxLength,
        keyboardType: TextInputType.multiline,
        textAlign: TextAlign.start,
        prefixIconData: Icons.short_text,
        hintText: ' ',
      ),
      description: isTitleEmpty
          ? null
          : isTitleValid
              ? null
              : context.localization.invalidTitle,
      descriptionColor: context.theme.colorScheme.error,
      isRequired: true,
    );
  }
}