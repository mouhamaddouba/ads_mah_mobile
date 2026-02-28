import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/core/values/enums/category_spec_type_enum.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ad_spec_widget_view_model_provider.dart';
import '../providers/ad_specs_controller_provider.dart';

class AdSpecWidget extends ConsumerWidget {
  const AdSpecWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final isLoadingAdSpecViewModels = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.isLoadingAdSpecViewModels,
      ),
    );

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

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon
        AppIconWidget(
          // iconData: Icons.list,
          iconPath: appAssets.checkboxList,
          // size: AppDimensions.iconSize20,
          withBackground: true,
          backgroundSize: AppDimensions.iconSize30,
          backgroundColor: AppColors.fillingSecondary,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category spec title
              AppTextWidget(
                categorySpecTitle,
                textColor: AppColors.gray10,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Value
              AppTextWidget(
                value,
                fontWeight: FontWeight.w800,
                children: !isQuantitative
                    ? null
                    : [
                        AppTextWidget(
                          ' ${measurementUnit ?? ''}',
                          fontWeight: FontWeight.w800,
                        )
                      ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
