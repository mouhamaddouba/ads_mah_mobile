import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppDiscountWidget extends ConsumerWidget {
  final double? value;
  final bool withPaddingStart;
  final bool withPaddingEnd;

  const AppDiscountWidget({
    super.key,
    required this.value,
    this.withPaddingStart = false,
    this.withPaddingEnd = false,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (value == 0.0 || value == null) {
      return SizedBox.shrink();
    }

    final formattedValue = (value is num && value == value!.toInt()) ? '${value!.toInt()}' : '$value';

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        AppContainerWidget(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: AppDimensions.marginOrPadding10,
          ),
          color: AppColors.green05,
          child: AppTextWidget(
            '${context.localization.discount} $formattedValue %',
            textColor: context.theme.colorScheme.onPrimary,
          ),
        ),
      ],
    ).addMargin(
      start: withPaddingStart ? AppDimensions.marginOrPadding10 : AppDimensions.zero,
      end: withPaddingEnd ? AppDimensions.marginOrPadding10 : AppDimensions.zero,
    );
  }
}
