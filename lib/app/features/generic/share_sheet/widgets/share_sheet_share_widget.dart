import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ShareSheetShareWidget extends StatelessWidget {
  final String url;
  final String image;
  final void Function() onTap;

  const ShareSheetShareWidget({
    super.key,
    required this.url,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppRippleWidget(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding10,
        ),
        child: Row(
          children: [
            // Image
            AppImageWidget(
              path: image,
              width: AppDimensions.shareIconsSize,
              height: AppDimensions.shareIconsSize,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // url
            Expanded(
              child: AppTextWidget(
                url,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w400,
                textColor: context.theme.textTheme.labelMedium!.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
