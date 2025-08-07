import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/generic/contact_us_sheet/contact_us_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/cupertino.dart';

class AppContactUsTextWidget extends StatelessWidget {
  final Color? textColor;

  const AppContactUsTextWidget({
    super.key,
    this.textColor,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      context.localization.havingTrouble,
      textAlign: TextAlign.center,
      textColor: textColor ?? context.theme.colorScheme.primary,
      fontWeight: FontWeight.w500,
      children: [
        // Space
        AppTextWidget(
          AppConstants.spaceText01,
        ),

        // Contact
        AppTextWidget(
          context.localization.reachOutToUs,
          textAlign: TextAlign.center,
          textColor: textColor ?? context.theme.colorScheme.primary,
          fontWeight: FontWeight.w500,
          isUnderlineShown: true,
          onTap: () async {
            context.showAppModalBottomSheet(
              isScrollControlled: false,
              widget: const ContactUsSheetView(),
            );
          },
        ),
      ],
    );
  }
}
