import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/values/enums/ads_sort_type_enum.dart';
import '../extensions/ads_filter_data_chips_extension.dart';
import '../values/search_texts.dart';

IconData _iconOf(AdsSortTypeEnum value) => switch (value) {
      AdsSortTypeEnum.popular => Icons.local_fire_department_outlined,
      AdsSortTypeEnum.latest => Icons.schedule_rounded,
      AdsSortTypeEnum.oldest => Icons.history_rounded,
      AdsSortTypeEnum.priceAscending => Icons.trending_up_rounded,
      AdsSortTypeEnum.priceDescending => Icons.trending_down_rounded,
      AdsSortTypeEnum.saveLatest => Icons.bookmark_added_outlined,
      AdsSortTypeEnum.saveOldest => Icons.bookmark_border_rounded,
    };

/// A short sheet to pick the order of results; the chosen row fills its check with a little
/// spring and the sheet closes on its own a beat later.
Future<AdsSortTypeEnum?> showAdsSortSheet({
  required BuildContext context,
  required AdsSortTypeEnum selected,
  List<AdsSortTypeEnum>? options,
}) {
  final values = options ??
      (AdsSortTypeEnum.values.toList()
        ..remove(AdsSortTypeEnum.saveLatest)
        ..remove(AdsSortTypeEnum.saveOldest));

  return showModalBottomSheet<AdsSortTypeEnum>(
    context: context,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.28),
    isScrollControlled: true,
    builder: (context) => _SortSheet(values: values, selected: selected),
  );
}

class _SortSheet extends StatefulWidget {
  final List<AdsSortTypeEnum> values;
  final AdsSortTypeEnum selected;

  const _SortSheet({
    required this.values,
    required this.selected,
  });

  @override
  State<_SortSheet> createState() => _SortSheetState();
}

class _SortSheetState extends State<_SortSheet> {
  late AdsSortTypeEnum _selected = widget.selected;

  Future<void> _pick(AdsSortTypeEnum value) async {
    HapticFeedback.selectionClick();
    setState(() => _selected = value);
    await Future<void>.delayed(const Duration(milliseconds: 260));
    if (mounted) Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = SearchTexts.of(context);

    return Container(
      margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
      padding: EdgeInsets.fromLTRB(8, 10, 8, 8 + MediaQuery.paddingOf(context).bottom * 0.5),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 5,
            decoration: BoxDecoration(
              color: scheme.onSurface.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            texts.sortTitle,
            style: TextStyle(fontSize: 16, height: 1.3, fontWeight: FontWeight.w800, color: scheme.onSurface),
          ),
          const SizedBox(height: 10),
          for (final (i, value) in widget.values.indexed)
            AppSettleIn(
              index: i,
              offsetY: 10,
              blur: 0,
              child: _SortRow(
                icon: _iconOf(value),
                label: adsSortTypeTitle(context.localization, value),
                selected: value == _selected,
                onTap: () => _pick(value),
              ),
            ),
        ],
      ),
    );
  }
}

class _SortRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SortRow({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: selected ? scheme.primary.withValues(alpha: 0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(icon, size: 21, color: selected ? scheme.primary : scheme.onSurface.withValues(alpha: 0.55)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.3,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected ? scheme.primary : scheme.onSurface,
                ),
              ),
            ),
            AnimatedContainer(
              duration: AppMotion.medium,
              curve: AppMotion.softBack,
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? scheme.primary : Colors.transparent,
                border: Border.all(color: selected ? scheme.primary : scheme.onSurface.withValues(alpha: 0.2), width: 1.6),
              ),
              child: AnimatedScale(
                scale: selected ? 1 : 0,
                duration: AppMotion.slow,
                curve: AppMotion.softBack,
                child: Icon(Icons.check_rounded, size: 15, color: scheme.onPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
