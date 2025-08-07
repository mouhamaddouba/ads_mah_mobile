import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/providers/choose_color_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/providers/color_widget_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ColorWidget extends ConsumerWidget {
  const ColorWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final index = ref.read(
      colorWidgetIndexProvider,
    );

    final viewModels = ref.read(
      chooseColorSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    var viewModel = viewModels[index];

    var selectedValue = ref.watch(
      chooseColorSheetControllerProvider.select(
        (value) => value.selectedValue,
      ),
    );

    final color = viewModel.data.hexToColor;

    return AppRippleWidget(
      radius: AppDimensions.height28,
      onTap: () {
        ref
            .read(
              chooseColorSheetControllerProvider.notifier,
            )
            .updateSelectedValue(
              value: viewModel.data,
            );
      },
      child: Container(
        height: AppDimensions.height40,
        width: AppDimensions.width40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
        child: color == selectedValue
            ? AppIconWidget(
                iconData: Icons.check,
                color: color.suitableForeground,
                size: AppDimensions.iconSize24,
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
