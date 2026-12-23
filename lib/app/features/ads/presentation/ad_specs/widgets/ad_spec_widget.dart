import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/features/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ad_spec_widget_view_model_provider.dart';

/// One spec as a tile: a tinted icon picked from the spec's title, the label and the value.
class AdSpecWidget extends ConsumerWidget {
  const AdSpecWidget({
    super.key,
  });

  /// Best-effort icon for a spec title (Arabic and English).
  static IconData iconFor(String title) {
    bool has(List<String> words) => words.any(title.contains);
    if (has(['ماركة', 'brand', 'Brand', 'الشركة'])) return Icons.verified_outlined;
    if (has(['سنة', 'موديل', 'year', 'Year'])) return Icons.event_outlined;
    if (has(['المسافة', 'ممشى', 'كم', 'Mileage'])) return Icons.speed_rounded;
    if (has(['الوقود', 'Fuel'])) return Icons.local_gas_station_outlined;
    if (has(['ناقل', 'Gear', 'Transmission'])) return Icons.settings_outlined;
    if (has(['الحالة', 'Condition'])) return Icons.auto_awesome_outlined;
    if (has(['المساحة', 'Area'])) return Icons.square_foot_rounded;
    if (has(['الغرف', 'غرف', 'Rooms'])) return Icons.bed_outlined;
    if (has(['الطابق', 'Floor'])) return Icons.stairs_outlined;
    if (has(['مفروش', 'Furnish'])) return Icons.weekend_outlined;
    if (has(['الذاكرة', 'RAM', 'رام'])) return Icons.memory_rounded;
    if (has(['السعة', 'التخزين', 'Storage'])) return Icons.sd_storage_outlined;
    if (has(['المقاس', 'Size'])) return Icons.straighten_rounded;
    if (has(['الخامة', 'Material'])) return Icons.texture_rounded;
    if (has(['العمر', 'Age'])) return Icons.cake_outlined;
    if (has(['الخبرة', 'Experience'])) return Icons.workspace_premium_outlined;
    if (has(['الدوام', 'Job'])) return Icons.schedule_rounded;
    if (has(['الأرض', 'Land'])) return Icons.landscape_outlined;
    if (has(['الخدمة', 'Service'])) return Icons.handyman_outlined;
    if (has(['النوع', 'Type'])) return Icons.category_outlined;
    return Icons.tune_rounded;
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final viewModel = ref.watch(
      adSpecWidgetViewModelProvider,
    );

    final adSpec = viewModel.data;

    final categorySpecTitle = adSpec.categorySpec.title ?? '';
    final value = adSpec.value;

    final isQuantitative = adSpec.categorySpec.type == CategorySpecTypeEnum.quantitative;
    final measurementUnit = !isQuantitative ? null : (adSpec.categorySpec as QuantitativeCategorySpec).measurementUnit;

    if (value.isNullOrEmpty) {
      return const SizedBox.shrink();
    }

    final number = int.tryParse(value);
    final formattedValue = number != null && number >= 10000 ? AppFormatUtils.formatPrice(price: number) : value;
    final shownValue = measurementUnit.isNullOrEmpty ? formattedValue : '$formattedValue ${measurementUnit!}';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(iconFor(categorySpecTitle), size: 19, color: scheme.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  categorySpecTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: scheme.onSurface.withValues(alpha: 0.55), height: 1.3),
                ),
                Text(
                  shownValue,
                  // Values without Arabic letters ("256 GB") read left to right
                  textDirection: RegExp(r'[\u0600-\u06FF]').hasMatch(shownValue) ? null : TextDirection.ltr,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
