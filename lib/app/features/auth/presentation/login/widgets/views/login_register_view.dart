import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';

class LoginRegisterView extends StatelessWidget {
  const LoginRegisterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    // return AppTextWidget(
    //   context.localization.dontHaveAnAccountRegister,
    //   textColor: context.theme.colorScheme.primary,
    //   fontWeight: FontWeight.w500,
    //   fontSize: AppDimensions.fontSize12,
    //   isFlexible: true,
    //   onTap: () {
    //     context.loginToRegister();
    //   },
    // );

    return Column(
      children: [
        // Don't have an account
        AppTextWidget(
          context.localization.dontHaveAnAccountRegister,
          textAlign: TextAlign.center,
          textColor: context.theme.textTheme.labelSmall!.color,
          fontWeight: FontWeight.w500,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // To register
        AppButtonWidget(
          text: context.localization.createANewAccount,
          textColor: context.theme.colorScheme.onSurface,
          // borderColor: context.theme.colorScheme.primary,
          color: context.theme.colorScheme.secondary,
          isGradient: false,
          // isBordered: true,
          onPressed: () {
            context.loginToRegister();
          },
        ),
      ],
    );
  }
}