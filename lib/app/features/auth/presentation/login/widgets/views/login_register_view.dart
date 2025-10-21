import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/providers/login_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/auth_purpose_enum.dart';

class LoginRegisterView extends StatelessWidget {
  const LoginRegisterView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Don't have an account
        AppTextWidget(
          context.localization.newToAppAndJoinUs,
          textAlign: TextAlign.center,
          textColor: context.textColorForSplashAndAuthPages,
          fontWeight: FontWeight.w500,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding04,
        ),

        // To register
        AppButtonWidget(
          text: context.localization.createANewAccount,
          textColor: context.theme.colorScheme.primary,
          borderColor: context.theme.colorScheme.primary,
          color: context.theme.colorScheme.surface,
          isGradient: false,
          isBordered: true,
          onPressed: () {
            context.loginToRegister();
          },
        ).addMargin(
          start: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
        )
      ],
    );
  }
}