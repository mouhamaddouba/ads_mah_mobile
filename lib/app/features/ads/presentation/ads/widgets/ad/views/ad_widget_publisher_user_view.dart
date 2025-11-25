import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AdWidgetPublisherUserView extends StatelessWidget {
  final String? userProfilePictureUri;
  final String? username;
  final String userDefaultImage;

  const AdWidgetPublisherUserView({
    super.key,
    required this.userProfilePictureUri,
    required this.username,
    required this.userDefaultImage,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Avatar
        AppImageWidget(
          path: userProfilePictureUri ?? userDefaultImage,
          width: AppDimensions.width30,
          height: AppDimensions.height30,
          radius: AppDimensions.radius30,
          backgroundColor: userProfilePictureUri != null ? null : AppColors.gray10,
          isPadding: userProfilePictureUri == null,
          paddingValue:
              userProfilePictureUri != null ? AppDimensions.zero : AppDimensions.marginOrPadding06,
          fit: BoxFit.cover,
          isRounded: true,
          isCircle: true,
          isCenter: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Username
        Expanded(
          child: AppTextWidget(
            username ?? '',
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}