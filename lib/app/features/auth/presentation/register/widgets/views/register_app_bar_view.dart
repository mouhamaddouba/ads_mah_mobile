import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/auth_register_step_enum.dart';
import '../../providers/register_controller_provider.dart';

class RegisterAppBarView extends StatelessWidget {
  const RegisterAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // KnowledgeBase
        // KnowledgeBaseWidget(),

        // Back
        const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Leading
        // AppDrawerWidget(
        //   openDrawer: openDrawer,
        // ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),

        // Title
        AppTextWidget(
          context.localization.createANewAccount,
          textAlign: TextAlign.start,
          fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
          textColor: context.theme.textTheme.headlineSmall!.color,
          fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
        ),

        // Spacer
        const Spacer(),

        // Step order
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final step = ref.watch(
              registerControllerProvider.select(
                (value) => value.step,
              ),
            );

            return AppTextWidget(
              '${context.localization.step} ${step.displayOrder}',
              textColor: AppColors.gray10,
              fontSize: AppDimensions.fontSize14,
              fontWeight: FontWeight.w500,
            );
          },
        ),
      ],
    );
  }
}