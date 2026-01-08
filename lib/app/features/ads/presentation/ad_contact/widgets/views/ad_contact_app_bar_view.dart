import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AdContactAppBarView extends StatelessWidget {
  const AdContactAppBarView({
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
        AppTextWidget(
          context.localization.message,
          textAlign: TextAlign.start,
          fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
          textColor: context.theme.textTheme.headlineSmall!.color,
          fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
        ),
      ],
    );
  }
}
