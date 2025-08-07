import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class CategoriesHeaderView extends StatelessWidget {
  const CategoriesHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.categories,
            fontSize: context.theme.textTheme.titleLarge!.fontSize!,
            fontWeight: context.theme.textTheme.titleLarge!.fontWeight!,
            textColor: context.theme.colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}
