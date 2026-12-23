import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/domain/entities/location_models.dart';
import 'package:ads_mah_mobile/l10n/localizations/app_localizations.dart';

import '../../../core/values/enums/ad_type_enum.dart';
import '../../../core/values/enums/ads_sort_type_enum.dart';
import '../../../domain/entities/ads_filter_data.dart';

/// One active filter shown as a removable chip on the search tab.
class AdsFilterChipItem {
  final String key;
  final String label;
  final AdsFilterData Function(AdsFilterData data) remove;

  const AdsFilterChipItem({
    required this.key,
    required this.label,
    required this.remove,
  });
}

extension AdsFilterDataChipsExtension on AdsFilterData {
  bool get _hasCategory => (selectedCategoryFilter.hierarchyRank ?? 0) > 0 && (selectedCategoryFilter.id ?? -1) != -1;

  /// Filters the user chose that differ from the defaults (sort is shown on its own).
  List<AdsFilterChipItem> activeChips(AppLocalizations l) {
    final chips = <AdsFilterChipItem>[];

    if (_hasCategory) {
      chips.add(
        AdsFilterChipItem(
          key: 'category',
          label: selectedCategoryFilter.title ?? l.category,
          remove: (d) => d.copyWith(
            selectedCategoryFilter: Category.defaultObj().copyWith(hierarchyRank: 0),
            selectableCategorySpecIdToValue: const {},
            multipleCategorySpecIdToValues: const {},
            quantitativeCategorySpecIdToMinAndMaxValues: const {},
            selectedCategoryFilterSpecIdToChildrenDependencySpecIds: const {},
          ),
        ),
      );
    }

    if (selectedAdTypeFilter != AdTypeEnum.values.first) {
      chips.add(
        AdsFilterChipItem(
          key: 'adType',
          label: switch (selectedAdTypeFilter) {
            AdTypeEnum.supply => l.supply,
            AdTypeEnum.demand => l.demand,
          },
          remove: (d) => d.copyWith(selectedAdTypeFilter: AdTypeEnum.values.first),
        ),
      );
    }

    final min = selectedAdMinPriceFilter.trim();
    final max = selectedAdMaxPriceFilter.trim();
    if (min.isNotEmpty || max.isNotEmpty) {
      final label = min.isNotEmpty && max.isNotEmpty
          ? '$min – $max ${l.sp}'
          : min.isNotEmpty
              ? '${l.minimumPrice} $min ${l.sp}'
              : '${l.maximumPrice} $max ${l.sp}';
      chips.add(
        AdsFilterChipItem(
          key: 'price',
          label: label,
          remove: (d) => d.copyWith(selectedAdMinPriceFilter: '', selectedAdMaxPriceFilter: ''),
        ),
      );
    }

    for (final entry in selectableCategorySpecIdToValue.entries) {
      final spec = categorySpecIdToCategorySpec[entry.key];
      chips.add(
        AdsFilterChipItem(
          key: 'selectable-${entry.key}',
          label: spec?.title == null ? '${entry.value.value}' : '${spec!.title}: ${entry.value.value}',
          remove: (d) => d.copyWith(
            selectableCategorySpecIdToValue: {...d.selectableCategorySpecIdToValue}..remove(entry.key),
          ),
        ),
      );
    }

    for (final entry in multipleCategorySpecIdToValues.entries) {
      if (entry.value.isEmpty) continue;
      final spec = categorySpecIdToCategorySpec[entry.key] as SelectableCategorySpec?;
      final values = entry.value.map((v) => v.value).join('، ');
      chips.add(
        AdsFilterChipItem(
          key: 'multiple-${entry.key}',
          label: spec?.title == null ? values : '${spec!.title}: $values',
          remove: (d) => d.copyWith(
            multipleCategorySpecIdToValues: {...d.multipleCategorySpecIdToValues}..remove(entry.key),
          ),
        ),
      );
    }

    for (final entry in quantitativeCategorySpecIdToMinAndMaxValues.entries) {
      final from = entry.value.value1.trim();
      final to = entry.value.value2.trim();
      if (from.isEmpty && to.isEmpty) continue;
      final spec = categorySpecIdToCategorySpec[entry.key] as QuantitativeCategorySpec?;
      final unit = spec?.measurementUnit == null ? '' : ' ${spec!.measurementUnit}';
      final range = from.isNotEmpty && to.isNotEmpty
          ? '$from – $to$unit'
          : from.isNotEmpty
              ? '${l.minimum} $from$unit'
              : '${l.maximum} $to$unit';
      chips.add(
        AdsFilterChipItem(
          key: 'quantitative-${entry.key}',
          label: spec?.title == null ? range : '${spec!.title}: $range',
          remove: (d) => d.copyWith(
            quantitativeCategorySpecIdToMinAndMaxValues: {...d.quantitativeCategorySpecIdToMinAndMaxValues}..remove(entry.key),
          ),
        ),
      );
    }

    final address = addressSelection;
    if (address?.governorate != null) {
      chips.add(
        AdsFilterChipItem(
          key: 'address',
          label: [address!.area?.name, address.city?.name, address.governorate?.name].whereType<String>().first,
          remove: (d) => d.copyWith(addressSelection: const LocationSelection()),
        ),
      );
    }

    return chips;
  }

  /// How many filters differ from the defaults, for the badge on the filter button.
  int activeFiltersCount(AppLocalizations l) => activeChips(l).length;

  bool get isDefaultSort => selectedAdSortTypeFilter == AdsSortTypeEnum.values.first;
}

/// Localized name of a sort type.
String adsSortTypeTitle(AppLocalizations l, AdsSortTypeEnum value) => switch (value) {
      AdsSortTypeEnum.popular => l.popular,
      AdsSortTypeEnum.latest => l.latest,
      AdsSortTypeEnum.oldest => l.oldest,
      AdsSortTypeEnum.priceAscending => l.priceAscending,
      AdsSortTypeEnum.priceDescending => l.priceDescending,
      AdsSortTypeEnum.saveLatest => l.latestSaved,
      AdsSortTypeEnum.saveOldest => l.oldestSaved,
    };
