import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_sort_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UserInfoDetailsPublishedAdsSortInputView extends HookConsumerWidget {
  const UserInfoDetailsPublishedAdsSortInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final sortTypeLocalizations = AdSortTypeEnum.values
        .map(
          (
            AdSortTypeEnum value,
          ) =>
              switch (value) {
            AdSortTypeEnum.latest => context.localization.latest,
            AdSortTypeEnum.priceAscending => context.localization.priceAscending,
          },
        )
        .toList();

    final sortTypeState = useState<AdSortTypeEnum>(
      AdSortTypeEnum.values.first,
    );

    return AppCustomDropDownWidget<AdSortTypeEnum>(
      // isEditingMode: !isSavingUserAccountInformation,
      values: AdSortTypeEnum.values,
      value: sortTypeState.value,
      valuesTitles: sortTypeLocalizations,
      onChanged: (
        AdSortTypeEnum value,
      ) {
        // _updateDropDowns(
        //   category: value,
        //   ref: ref,
        //   dropDowns: dropDowns,
        // );
        //
        // final controller = ref.read(
        //   publishAdControllerProvider.notifier,
        // );
        // controller.updateSelectedCategory(
        //   category: value,
        // );
      },
    );
  }
}