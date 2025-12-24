import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/values/app_dimensions.dart';
import '../../../../../global_widgets/app_text_widget.dart';

class SecurityAppBarView extends StatelessWidget {
  const SecurityAppBarView({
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

        // Breadcrumb nav
        Expanded(
          // Profile
          child: AppTextWidget(
            '${context.localization.myProfile} / ',
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.textTheme.headlineSmall!.color,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
            onTap: () {
              // context.settingsToProfile();
            },
            children: [
              // Security
              AppTextWidget(
                context.localization.connectionAndSecurity,
                textAlign: TextAlign.start,
                fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
                // textColor: context.theme.textTheme.headlineSmall!.color,
                // textColor: context.theme.colorScheme.primary,
                fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
                maxLines: 1,
                onTap: () {},
              ),
            ],
          ),
        ),

        // const ProfileEditView(),
      ],
    );
  }
}