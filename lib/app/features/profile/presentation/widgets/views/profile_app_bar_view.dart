import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../core/values/app_dimensions.dart';
import '../../../../../global_widgets/app_text_widget.dart';
import 'profile_edit_view.dart';

class ProfileAppBarView extends StatelessWidget {
  const ProfileAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      children: [
        // Back
        // const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.profile,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            // textColor: context.theme.textTheme.headlineSmall!.color,
            textColor: context.theme.colorScheme.primary,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
          ),
        ),

        // const ProfileEditView(),
      ],
    );
  }
}