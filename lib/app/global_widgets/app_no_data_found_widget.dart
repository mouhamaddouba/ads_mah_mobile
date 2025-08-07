import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';
import 'app_image_widget.dart';
import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppNoDataFoundWidget extends StatelessWidget {
  final String? image;
  final void Function()? onRefresh;

  const AppNoDataFoundWidget({
    super.key,
    this.image,
    this.onRefresh,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Image
          if (image != null && onRefresh != null)
            AppRippleWidget(
              onTap: onRefresh,
              child: Container(
                height: AppDimensions.height150,
                width: AppDimensions.width150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: AppImageWidget(
                  path: image,
                  // color: AppColors.primary,
                ),
              ),
            ),

          // Space
          image != null && onRefresh != null
              ? const SizedBox(
                  height: AppDimensions.height20,
                )
              : const SizedBox.shrink(),

          // Text
          AppTextWidget(
            context.localization.noDataFound,
            textColor: context.theme.colorScheme.secondary,
            fontSize: context.theme.textTheme.titleMedium!.fontSize!,
            isFlexible: true,
            withBackground: true,
            backgroundColor: Colors.transparent,
            onWidgetTap: onRefresh,
            suffix: onRefresh == null
                ? null
                : AppIconWidget(
                    iconData: Icons.refresh,
                    color: context.theme.colorScheme.secondary,
                  ),
          ),
        ],
      ),
    );
  }
}
