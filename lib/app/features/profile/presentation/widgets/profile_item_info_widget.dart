import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfileItemInfoWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isPhoneNumber;

  const ProfileItemInfoWidget({
    super.key,
    required this.icon,
    required this.title,
    this.isPhoneNumber = false,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Icon
        AppIconWidget(
          iconData: icon,
          color: context.theme.colorScheme.primary,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Title
        AppTextWidget(
          title,
          textDirection: isPhoneNumber ? TextDirection.ltr : TextDirection.rtl,
          textColor: context.theme.textTheme.titleMedium!.color,
        ),
      ],
    );
  }
}
