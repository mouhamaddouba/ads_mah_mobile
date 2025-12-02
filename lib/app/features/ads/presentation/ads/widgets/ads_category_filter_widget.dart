import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdsCategoryFilterWidget extends ConsumerWidget {
  final List<Category> categories;

  const AdsCategoryFilterWidget({
    super.key,
    required this.categories,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final categoryIdToCategory = ref.watch(
      adsControllerProvider.select(
        (value) => value.categoryIdToCategory,
      ),
    );

    final deepestSelectedCategory = ref.watch(
      adsControllerProvider.select(
        (value) => value.deepestSelectedCategory,
      ),
    );

    final parentCategory = categoryIdToCategory[categories.firstOrNull?.parent?.id ?? -1];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppTextWidget(
          categories.first.hierarchyRank == 1
              ? context.localization.category
              : parentCategory?.title ?? context.localization.category,
          fontWeight: FontWeight.w800,
          textAlign: TextAlign.center,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        AppContainerWidget(
          padding: EdgeInsetsDirectional.zero,
          borderRadius: AppDimensions.zero,
          child: Row(
            children: [
              // Selected category
              AppTextWidget(
                deepestSelectedCategory?.title ?? context.localization.all,
              ),

              // Spacer
              const Spacer(),

              // Arrow
              AppIconWidget(
                iconData: Icons.arrow_forward_ios,
              ),
            ],
          ),
          onTap: () {
            // open categories passed to this widget to select recursively
          },
        ),
      ],
    );
  }
}