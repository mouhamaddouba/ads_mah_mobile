import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AppTitleContentWidget extends StatelessWidget {
  final String title;
  final String content;

  const AppTitleContentWidget({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppTextWidget(
          title,
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w700,
          textColor: context.theme.textTheme.titleMedium!.color,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding02,
        ),

        // Content
        AppTextWidget(
          content,
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w400,
          textColor: context.theme.textTheme.bodyMedium!.color,
        ),
      ],
    );
  }
}
