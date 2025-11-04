import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PublishAdAppBarView extends StatelessWidget {
  const PublishAdAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Back
        const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.publishAd,
            textAlign: TextAlign.start,
            // fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            fontSize: AppDimensions.fontSize24,
            // textColor: context.theme.textTheme.headlineSmall!.color,
            textColor: context.theme.colorScheme.primary,
            // fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            fontWeight: FontWeight.w400,
            maxLines: 1,
          ),
        ),

        // const ProfileEditView(),
      ],
    );
  }
}