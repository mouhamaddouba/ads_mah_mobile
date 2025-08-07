import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';

import '../app_text_widget.dart' show AppTextWidget;

class AppFreeDeliveryWidget extends StatelessWidget {
  const AppFreeDeliveryWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SizedBox(
      width: context.width,
      child: AppTextWidget(
        context.localization.freeDeliveryForTheFirstOrder,
        textColor: AppColors.green05,
        fontWeight: FontWeight.w600,
        isChip: true,
        withBackground: true,
        backgroundColor: AppColors.green05.applyOpacity(
          value: AppConstants.opacity_01,
        ),
        prefix: AppIconWidget(
          iconData: Icons.delivery_dining_outlined,
          size: AppDimensions.iconSize24,
          color: AppColors.green05,
        ),
      ),
    );
  }
}
