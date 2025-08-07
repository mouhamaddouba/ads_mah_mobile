import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_fonts.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

import '../../routing/reset_password_routing.dart';

class ResetPasswordLoginView extends StatelessWidget {
  const ResetPasswordLoginView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      context.localization.backToLogin,
      textAlign: TextAlign.center,
      textColor: context.textColorForSplashAndAuthPages,
      textStyle: TextStyle(
        color: context.textColorForSplashAndAuthPages,
        decoration: TextDecoration.underline,
        decorationColor: context.textColorForSplashAndAuthPages,
        fontFamily: AppFonts.family,
      ),
      isFlexible: true,
      isChip: true,
      withBackground: true,
      backgroundColor: AppColors.transparent,
      backgroundVerticalPadding: AppDimensions.zero,
      backgroundRadius: AppDimensions.radius08,
      onTapColor: context.textColorForSplashAndAuthPages.withOpacity(
        AppConstants.opacity_03,
      ),
      onWidgetTap: () {
        context.toLogin();
      },
    );
  }
}
