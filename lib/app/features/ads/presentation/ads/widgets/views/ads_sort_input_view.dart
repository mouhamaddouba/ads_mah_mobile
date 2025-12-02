import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_sort_type_enum.dart';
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
            AdSortTypeEnum value,
          ) =>
              switch (value) {
            AdSortTypeEnum.popular => context.localization.popular,
            AdSortTypeEnum.latest => context.localization.latest,
            AdSortTypeEnum.oldest => context.localization.oldest,
            AdSortTypeEnum.priceAscending => context.localization.priceAscending,
            AdSortTypeEnum.priceDescending => context.localization.priceDescending,
            AdSortTypeEnum.saveLatest => context.localization.latestSaved,
            AdSortTypeEnum.saveOldest => context.localization.oldestSaved,
          },
        )
        .toList();

    final sortTypeState = useState<AdSortTypeEnum>(
      allowedSortTypes.first,
    );

    return AppCustomDropDownWidget<AdSortTypeEnum>(
      // isEditingMode: !isSavingUserAccountInformation,
      values: allowedSortTypes,
      value: sortTypeState.value,
      valuesTitles: sortTypeLocalizations,
      onChanged: (
        AdSortTypeEnum value,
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