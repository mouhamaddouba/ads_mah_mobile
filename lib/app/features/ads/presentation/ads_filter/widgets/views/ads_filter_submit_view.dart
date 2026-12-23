import 'package:ads_mah_mobile/app/features/ads/presentation/ads_search/providers/ads_search_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_primary_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads_search/values/search_texts.dart';
import '../../providers/ads_filter_controller_provider.dart';

class AdsFilterSubmitView extends ConsumerWidget {
  const AdsFilterSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSelectedAdMinPriceFilterValid = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.isSelectedAdMinPriceFilterValid,
      ),
    );

    final isSelectedAdMaxPriceFilterValid = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.isSelectedAdMaxPriceFilterValid,
      ),
    );

    final areSpecsValid = ref.watch(
      adsFilterControllerProvider.select(
        (value) {
          final quantitativeValues = value.data.quantitativeCategorySpecIdToMinAndMaxValues;
          final specs = value.data.categorySpecIdToCategorySpec;

          for (final quantitativeValue in quantitativeValues.entries) {
            final specId = quantitativeValue.key;
            final minAndMax = quantitativeValue.value;
            final spec = specs[specId] as QuantitativeCategorySpec?;

            if (spec == null) {
              return true;
            }

            final isMinValid = value.data.isQuantitativeSpecValueWithinConstraintsRange(
              spec: spec,
              value: minAndMax.value1,
              isForMaxValue: false,
            );
            final isMaxValid = value.data.isQuantitativeSpecValueWithinConstraintsRange(
              spec: spec,
              value: minAndMax.value2,
              isForMaxValue: true,
            );

            if (!isMinValid || !isMaxValid) {
              return false;
            }
          }

          return true;
        },
      ),
    );

    final isInputValid =
        isSelectedAdMinPriceFilterValid && isSelectedAdMaxPriceFilterValid && areSpecsValid;

    return AuthPrimaryButtonWidget(
      label: SearchTexts.of(context).showResults,
      icon: Icons.search_rounded,
      disabled: !isInputValid,
      onPressed: () {
        final data = ref.read(
          adsFilterControllerProvider.select(
            (value) => value.data,
          ),
        );

        final searchController = ref.read(
          adsSearchControllerProvider.notifier,
        );
        searchController.updateAdsFilterData(
          data: data,
        );
        searchController.getAllFilteredAds(
          onSuccess: (
            String message,
          ) async {},
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {},
        );

        Navigator.of(context).maybePop();
      },
    );
  }
}