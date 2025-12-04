import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_sort_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdsSortInputView extends HookConsumerWidget {
  const AdsSortInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final allowedSortTypes = ref.watch(
      adsControllerProvider.select(
        (value) => value.allowedSortTypes,
      ),
    );

    final sortTypeLocalizations = allowedSortTypes
        .map(
          (
            AdsSortTypeEnum value,
          ) =>
              switch (value) {
            AdsSortTypeEnum.popular => context.localization.popular,
            AdsSortTypeEnum.latest => context.localization.latest,
            AdsSortTypeEnum.oldest => context.localization.oldest,
            AdsSortTypeEnum.priceAscending => context.localization.priceAscending,
            AdsSortTypeEnum.priceDescending => context.localization.priceDescending,
            AdsSortTypeEnum.saveLatest => context.localization.latestSaved,
            AdsSortTypeEnum.saveOldest => context.localization.oldestSaved,
          },
        )
        .toList();

    final sortTypeState = useState<AdsSortTypeEnum>(
      allowedSortTypes.first,
    );

    return AppCustomDropDownWidget<AdsSortTypeEnum>(
      // isEditingMode: !isSavingUserAccountInformation,
      values: allowedSortTypes,
      value: sortTypeState.value,
      valuesTitles: sortTypeLocalizations,
      onChanged: (
        AdsSortTypeEnum value,
      ) {
        final adsController = ref.read(
          adsControllerProvider.notifier,
        );
        adsController.updateSortType(
          sortType: value,
        );
      },
    );
  }
}