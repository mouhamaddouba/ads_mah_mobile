import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class GeneralOperationsHeaderView extends StatelessWidget {
  const GeneralOperationsHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.chooseAnOperation,
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w500,
            textColor: context.theme.textTheme.titleMedium!.color,
          ),
        ),
      ],
    );
  }
}
