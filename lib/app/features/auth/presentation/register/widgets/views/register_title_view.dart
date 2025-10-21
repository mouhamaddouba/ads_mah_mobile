import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/register_controller_provider.dart';

class RegisterTitleView extends StatelessWidget {
  const RegisterTitleView({
    super.key,
  });

  @override
  Widget build(
    context,
  ) {
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: Row(
        children: [
          // Title
          AppTextWidget(
            context.localization.createAccount,
            textColor: context.theme.colorScheme.primary,
            fontSize: AppDimensions.fontSize24,
            fontWeight: FontWeight.w600,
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
                '${context.localization.step} ${step.displayOrder} / ${AuthRegisterStepEnum.values.length}',
                textColor: context.theme.colorScheme.onSurface,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w500,
              );
            },
          ),
        ],
      ),
    );
  }
}