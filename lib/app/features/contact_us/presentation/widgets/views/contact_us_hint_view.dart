import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class ContactUsHintView extends StatelessWidget {
  const ContactUsHintView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      context.localization.doNotHesitateToContactUsOnSocialMediaPlatforms,
      fontSize: AppDimensions.fontSize16,
      textColor: context.theme.colorScheme.primary,
      fontWeight: FontWeight.w600,
    );
  }
}
