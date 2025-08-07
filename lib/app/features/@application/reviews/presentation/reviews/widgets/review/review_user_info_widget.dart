import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/review index_provider.dart';
import '../../providers/reviews_controller_provider.dart';

class ReviewUserInfoWidget extends ConsumerWidget {
  const ReviewUserInfoWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      reviewsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      reviewIndexProvider,
    );

    final user = viewModels[index].data.user;

    final path = user?.image?.url.toResourcesUploadsUrl ?? AppAssets.getInstance().profileUser();

    return Row(
      children: [
        // image
        AppImageWidget(
          path: path,
          width: AppDimensions.width60,
          height: AppDimensions.height60,
          isRounded: true,
          radius: AppDimensions.radius08,
          fit: BoxFit.cover,
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextWidget(
              user?.nickName ?? '',
            ),
            AppTextWidget(
              user?.email ?? '',
            ),
            AppTextWidget(
              user?.phoneNumber ?? '',
              textDirection: user?.phoneNumber.textDirection,
            ),
          ],
        ),
      ],
    );
  }
}
