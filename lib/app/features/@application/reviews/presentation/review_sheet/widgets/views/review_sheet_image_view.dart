import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/review_sheet_controller_provider.dart';

class ReviewSheetImageView extends ConsumerWidget {
  const ReviewSheetImageView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final image = ref.watch(
      reviewSheetControllerProvider.select(
        (value) => value.image,
      ),
    );

    if (image == null) {
      return SizedBox.shrink();
    }

    final path = image.url.toResourcesUploadsUrl;

    return AppImageWidget(
      path: path,
      height: AppDimensions.height120,
      width: AppDimensions.width120,
      isRounded: true,
      radius: AppDimensions.radius08,
      backgroundColor: context.theme.colorScheme.secondary,
      fit: BoxFit.cover,
    );
  }
}
