import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class ProfileSettingsView extends StatelessWidget {
  const ProfileSettingsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Title
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.settings,
            fontWeight: FontWeight.w600,
            fontSize: AppDimensions.fontSize20,
          ),
        ),
      ],
    );
  }
}