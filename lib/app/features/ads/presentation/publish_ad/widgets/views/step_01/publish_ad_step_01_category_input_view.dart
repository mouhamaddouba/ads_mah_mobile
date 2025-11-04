import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../hooks/publish_ad_title_hook.dart';
import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep01CategoryInputView extends HookConsumerWidget {
  const PublishAdStep01CategoryInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final publishAdTitle = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.title,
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

    final categories = [
      Category.defaultObj().copyWith(
        title: 'hello1',
      ),
      Category.defaultObj().copyWith(
        title: 'hello2',
      ),
      Category.defaultObj().copyWith(
        title: 'hello3',
      ),
    ];

    return AppLabelValueWidget(
      label: context.localization.personalTitle,
      valueWidget: AppCustomDropDownWidget<Category>(
        // isEditingMode: !isSavingUserAccountInformation,
        initialValue: categories.first,
        values: categories,
        valuesLocalizations: [
          context.localization.mister,
          context.localization.misses,
          context.localization.misses,
        ],
        onChanged: (
          Category value,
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
              category: value,
            ),
          );
        },
      ),
      isRequired: true,
    );
  }
}