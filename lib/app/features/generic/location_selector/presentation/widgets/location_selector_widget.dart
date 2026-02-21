import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/domain/entities/location_models.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/providers/location_selector_providers.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_drop_down_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../app/core/values/app_dimensions.dart';

class LocationSelectorWidget extends HookConsumerWidget {
  final LocationSelection? initialSelection;
  final ValueChanged<LocationSelection> onChanged;
  final bool isRequired;
  final bool isVertical;

  const LocationSelectorWidget({
    super.key,
    this.initialSelection,
    required this.onChanged,
    this.isRequired = false,
    this.isVertical = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final locationListAsync = ref.watch(locationListProvider);

    final selectedGovernorate = useState<LocationGovernorate?>(
      initialSelection?.governorate,
    );
    final selectedCity = useState<LocationCity?>(
      initialSelection?.city,
    );
    final selectedArea = useState<LocationArea?>(
      initialSelection?.area,
    );

    // Sync initialSelection with full governorates list via useEffect (backup for delayed loads)
    useEffect(
      () {
        if (locationListAsync.hasValue && initialSelection != null) {
          final allGovernorates = locationListAsync.value!;

          final needsResolution =
              (initialSelection?.governorate != null && (selectedGovernorate.value == null || selectedGovernorate.value!.cities.isEmpty));

          if (!needsResolution) {
            return null;
          }

          // Resolve governorate by ID
          if (initialSelection?.governorate != null) {
            final govId = initialSelection!.governorate!.id;
            final resolvedGov = allGovernorates.cast<LocationGovernorate?>().firstWhere(
                  (g) => g?.id == govId,
                  orElse: () => null,
                );

            if (resolvedGov != null) {
              selectedGovernorate.value = resolvedGov;

              // Resolve city within the resolved governorate
              if (initialSelection?.city != null) {
                final cityId = initialSelection!.city!.id;
                final resolvedCity = resolvedGov.cities.cast<LocationCity?>().firstWhere(
                      (c) => c?.id == cityId,
                      orElse: () => null,
                    );

                if (resolvedCity != null) {
                  selectedCity.value = resolvedCity;

                  // Resolve area within the resolved city
                  if (initialSelection?.area != null) {
                    final areaId = initialSelection!.area!.id;
                    final resolvedArea = resolvedCity.areas.cast<LocationArea?>().firstWhere(
                          (a) => a?.id == areaId,
                          orElse: () => null,
                        );

                    if (resolvedArea != null) {
                      selectedArea.value = resolvedArea;
                    }
                  }
                }
              }
            }
          }
        }
        return null;
      },
      [
        locationListAsync.hasValue,
        initialSelection,
      ],
    );

    void notifyChanged() {
      onChanged(
        LocationSelection(
          governorate: selectedGovernorate.value,
          city: selectedCity.value,
          area: selectedArea.value,
        ),
      );
    }

    return locationListAsync.when(
      data: (governorates) {
        final cities = selectedGovernorate.value?.cities ?? [];
        final areas = selectedCity.value?.areas ?? [];

        return isVertical
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGovernorateDropdown(
                    context,
                    governorates,
                    selectedGovernorate,
                    selectedCity,
                    selectedArea,
                    notifyChanged,
                  ),
                  const Gap(AppDimensions.marginOrPadding16),
                  _buildCityDropdown(
                    context,
                    cities,
                    selectedGovernorate,
                    selectedCity,
                    selectedArea,
                    notifyChanged,
                  ),
                  const Gap(AppDimensions.marginOrPadding16),
                  _buildAreaDropdown(
                    context,
                    areas,
                    selectedCity,
                    selectedArea,
                    notifyChanged,
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: _buildGovernorateDropdown(
                      context,
                      governorates,
                      selectedGovernorate,
                      selectedCity,
                      selectedArea,
                      notifyChanged,
                    ),
                  ),
                  const Gap(AppDimensions.marginOrPadding08),
                  Expanded(
                    child: _buildCityDropdown(
                      context,
                      cities,
                      selectedGovernorate,
                      selectedCity,
                      selectedArea,
                      notifyChanged,
                    ),
                  ),
                  const Gap(AppDimensions.marginOrPadding08),
                  Expanded(
                    child: _buildAreaDropdown(
                      context,
                      areas,
                      selectedCity,
                      selectedArea,
                      notifyChanged,
                    ),
                  ),
                ],
              );
      },
      loading: () => const SizedBox(
        height: 100,
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (err, stack) => AppTextWidget(
        err.toString(),
        textColor: context.theme.colorScheme.error,
      ),
    );
  }

  Widget _buildGovernorateDropdown(
    BuildContext context,
    List<LocationGovernorate> items,
    ValueNotifier<LocationGovernorate?> selectedGovernorate,
    ValueNotifier<LocationCity?> selectedCity,
    ValueNotifier<LocationArea?> selectedArea,
    VoidCallback notifyChanged,
  ) {
    final value = items.cast<LocationGovernorate?>().firstWhere(
          (e) => e?.id == selectedGovernorate.value?.id,
          orElse: () => items.cast<LocationGovernorate?>().firstWhere(
                (e) => e?.name == selectedGovernorate.value?.name,
                orElse: () => null,
              ),
        );

    return AppLabelValueWidget(
      label: context.localization.governorate,
      isRequired: isRequired,
      valueWidget: AppCustomDropDownWidget<LocationGovernorate>(
        values: items,
        valuesTitles: items.map((e) => e.name).toList(),
        value: value,
        onChanged: (value) {
          if (value != selectedGovernorate.value) {
            selectedGovernorate.value = value;
            selectedCity.value = null; // Reset city
            selectedArea.value = null; // Reset area
            notifyChanged();
          }
        },
      ),
    );
  }

  Widget _buildCityDropdown(
    BuildContext context,
    List<LocationCity> items,
    ValueNotifier<LocationGovernorate?> selectedGovernorate,
    ValueNotifier<LocationCity?> selectedCity,
    ValueNotifier<LocationArea?> selectedArea,
    VoidCallback notifyChanged,
  ) {
    final value = items.cast<LocationCity?>().firstWhere(
          (e) => e?.id == selectedCity.value?.id,
          orElse: () => items.cast<LocationCity?>().firstWhere(
                (e) => e?.name == selectedCity.value?.name,
                orElse: () => null,
              ),
        );

    return AppLabelValueWidget(
      label: context.localization.city,
      isRequired: isRequired,
      valueWidget: AppCustomDropDownWidget<LocationCity>(
        isEditingMode: selectedGovernorate.value != null,
        values: items,
        valuesTitles: items.map((e) => e.name).toList(),
        value: value,
        onChanged: (value) {
          if (value != selectedCity.value) {
            selectedCity.value = value;
            selectedArea.value = null; // Reset area
            notifyChanged();
          }
        },
      ),
      description: items.isEmpty && selectedGovernorate.value != null ? context.localization.noDataFound : null,
    );
  }

  Widget _buildAreaDropdown(
    BuildContext context,
    List<LocationArea> items,
    ValueNotifier<LocationCity?> selectedCity,
    ValueNotifier<LocationArea?> selectedArea,
    VoidCallback notifyChanged,
  ) {
    final value = items.cast<LocationArea?>().firstWhere(
          (e) => e?.id == selectedArea.value?.id,
          orElse: () => items.cast<LocationArea?>().firstWhere(
                (e) => e?.name == selectedArea.value?.name,
                orElse: () => null,
              ),
        );

    return AppLabelValueWidget(
      label: '${context.localization.area}/${context.localization.neighborhood}',
      isRequired: false, // Usually area might be optional or dependent
      valueWidget: AppCustomDropDownWidget<LocationArea>(
        isEditingMode: selectedCity.value != null,
        values: items,
        valuesTitles: items.map((e) => e.name).toList(),
        value: value,
        onChanged: (value) {
          if (value != selectedArea.value) {
            selectedArea.value = value;
            notifyChanged();
          }
        },
      ),
      description: items.isEmpty && selectedCity.value != null ? context.localization.noDataFound : null,
    );
  }
}
