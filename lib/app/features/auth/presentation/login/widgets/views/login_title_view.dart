import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class LoginTitleView extends StatelessWidget {
  const LoginTitleView({
    super.key,
  });

  @override
  Widget build(
    context,
  ) {
    return AppTextWidget(
      context.localization.login,
      textColor: context.theme.colorScheme.primary,
      fontSize: AppDimensions.fontSize20,
      fontWeight: FontWeight.w600,
    );
  }
}