import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_contact_enum.dart';
import 'package:ads_mah_mobile/app/features/generic/contact_us_sheet/providers/contact_us_sheet_social_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/contact_us_sheet_controller_provider.dart';

class ContactUsSheetSocialWidget extends ConsumerWidget {
  const ContactUsSheetSocialWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final socials = ref.watch(
      contactUsSheetControllerProvider.select(
        (value) => value.socials,
      ),
    );

    final index = ref.watch(
      contactUsSheetSocialIndexProvider,
    );

    final social = socials[index];

    if (social.platform.isEmpty || social.value.isEmpty) {
      return const SizedBox.shrink();
    }

    return AppRippleWidget(
      onTap: () async {
        await AppLauncherUtils.launchInBrowser(
          social.value,
        );
      },
      child: Padding(
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding10,
        ),
        child: Row(
          children: [
            // Image
            AppIconWidget(
              size: AppDimensions.iconSize20,
              color: context.theme.textTheme.headlineSmall!.color,
              iconPath: AppContactEnum.getIcon(
                platform: AppContactEnum.whatsapp.platform,
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // url
            Expanded(
              child: AppTextWidget(
                social.value,
                fontSize: AppDimensions.fontSize14,
                fontWeight: FontWeight.w400,
                textColor: context.theme.textTheme.labelMedium!.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
