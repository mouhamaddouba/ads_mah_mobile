import 'package:flutter/material.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';

class NotificationUpsertAppBarView extends StatelessWidget {
  const NotificationUpsertAppBarView({
    super.key,
  });

  @override
  Widget build(BuildContext context,) {
    return Row(
      children: [
        // Back widget
        const AppBackWidget(),

        // Space
        const SizedBox(
          width: AppDimensions.width16,
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.addNotification,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.textTheme.headlineSmall!.color,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
