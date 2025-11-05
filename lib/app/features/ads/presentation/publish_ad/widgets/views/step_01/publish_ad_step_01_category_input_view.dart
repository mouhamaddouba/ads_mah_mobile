import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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
    // final publishAdTitle = ref.watch(
    //   publishAdControllerProvider.select(
    //     (value) => value.ad.title,
    //   ),
    // );

    final categories = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.categories,
      ),
    );

    final categoriesLocalizations = categories
        .map(
          (
            Category category,
          ) =>
              category.title ?? '',
        )
        .toList();

    // final publishAdTitleTextEditingController = usePublishAdTitle(
    //   ref: ref,
    //   initialText: publishAdTitle,
    // );

    // final isTitleValid = ref.read(
    //   publishAdControllerProvider.select(
    //     (value) => value.ad.isTitleValid,
    //   ),
    // );
    //
    // final isTitleEmpty = publishAdTitleTextEditingController.text.isEmpty;

    // I had to use this because I was getting errors, even though I used afterViewReady with loading circle
    if (categories.isEmpty) {
      return const SizedBox.shrink();
    }

    return AppLabelValueWidget(
      label: context.localization.category,
      valueWidget: Column(
        children: [
          AppCustomDropDownWidget<Category>(
            // isEditingMode: !isSavingUserAccountInformation,
            initialValue: categories.first,
            values: categories,
            valuesLocalizations: categoriesLocalizations,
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
        ],
      ),
      isRequired: true,
    );
  }
}