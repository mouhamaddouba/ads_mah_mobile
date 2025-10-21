import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/routing/register_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

class RegisterLoginView extends StatelessWidget {
  const RegisterLoginView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Have an account
        AppTextWidget(
          context.localization.haveAnAccount,
          textAlign: TextAlign.center,
          textColor: context.theme.textTheme.labelSmall!.color,
          fontWeight: FontWeight.w500,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding04,
        ),

        // To login
        AppButtonWidget(
          text: context.localization.login,
          textColor: context.theme.colorScheme.primary,
          borderColor: context.theme.colorScheme.primary,
          color: context.theme.colorScheme.surface,
          isGradient: false,
          isBordered: true,
          onPressed: () {
            context.registerToLogin();
          },
        ).addMargin(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        )
      ],
    );
  }
}