import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_contact_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_contact_bass_widget.dart';

class AppContactInfoSocialWidget extends ConsumerWidget {
  final ContactInfo? contactInfo;

  const AppContactInfoSocialWidget({
    super.key,
    required this.contactInfo,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final socialInfos = contactInfo?.socialInfos ?? [];

    if (socialInfos.isEmpty) {
      return SizedBox.shrink();
    }

    return AppLabelValueWidget(
      label: context.localization.socialMedia,
      valueWidget: ListView.separated(
        padding: EdgeInsets.zero,
        itemCount: socialInfos.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          final socialInfo = socialInfos[index];

          return AppContactBassWidget(
            text: socialInfo.url,
            imagePath: AppContactEnum.getIcon(
              platform: socialInfo.platform,
            ),
            onWidgetTap: () {
              AppLauncherUtils.launchInBrowser(
                socialInfo.url,
              );
            },
            isExpanded: false,
            withMarginBottom: false,
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) {
          return Gap(
            AppDimensions.marginOrPadding10,
          );
        },
      ),
    );
  }
}
