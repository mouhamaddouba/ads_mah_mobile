import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_filter_options_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_generative_cover_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_filter_controller_provider.dart';

class AdsFilterCategoryWidget extends ConsumerWidget {
  final bool isRoot;
  final bool isChooseAllOrThisCategory;
  final Category? category;

  const AdsFilterCategoryWidget({
    super.key,
    this.isRoot = false,
    this.isChooseAllOrThisCategory = false,
    this.category,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedCategoryFilter = ref.watch(
      adsFilterControllerProvider.select(
        (value) => value.data.selectedCategoryFilter,
      ),
    );

    final label = isChooseAllOrThisCategory
        ? isRoot
            ? context.localization.all
            : category?.title ?? context.localization.category
        : isRoot
            ? selectedCategoryFilter.hierarchyRank == 0
                ? context.localization.all
                : selectedCategoryFilter.title ?? context.localization.category
            : category?.title ?? context.localization.category;
    final lookCategory = isRoot && !isChooseAllOrThisCategory ? selectedCategoryFilter : category;
    final isAll = label == context.localization.all;
    final look = AppCategoryLook.forTitle(lookCategory?.title, fallbackId: lookCategory?.id);
    final scheme = Theme.of(context).colorScheme;

    return AppPressable(
      pressedScale: 0.98,
      onTap: () {
        final controller = ref.read(
          adsFilterControllerProvider.notifier,
        );
        controller.updateSelectedCategoryFilter(
          category: isRoot
              ? Category.defaultObj().copyWith(
                  hierarchyRank: 0,
                )
              : category!,
        );

        if (isChooseAllOrThisCategory) {
          controller.updateCurrentFilterOptions(
            currentFilterOptions: AdsFilterOptionsTypeEnum.root,
          );
          return;
        }

        if (category?.children.isNullOrEmpty ?? false) {
          controller.updateCurrentFilterOptions(
            currentFilterOptions: AdsFilterOptionsTypeEnum.root,
          );
          return;
        }

        if (isRoot) {
          controller.updateCurrentFilterOptions(
            currentFilterOptions: AdsFilterOptionsTypeEnum.category,
          );
        }
      },
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 10, 8),
        decoration: BoxDecoration(
          color: scheme.onSurface.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: isAll
                    ? null
                    : LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [look.from, look.to],
                      ),
                color: isAll ? scheme.primary.withValues(alpha: 0.10) : null,
              ),
              child: Icon(isAll ? Icons.apps_rounded : look.icon, size: 18, color: isAll ? scheme.primary : Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14.5, height: 1.3, fontWeight: FontWeight.w700, color: scheme.onSurface),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 22, color: scheme.onSurface.withValues(alpha: 0.3)),
          ],
        ),
      ),
    );
  }
}
