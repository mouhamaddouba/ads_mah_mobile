import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_contact_bass_widget.dart';

class AppContactInfoSupportLinkWidget extends ConsumerWidget {
  final ContactInfo? contactInfo;

  const AppContactInfoSupportLinkWidget({
    super.key,
    required this.contactInfo,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final supportLink = contactInfo?.supportLink ?? '';

    if (supportLink.isEmpty) {
      return SizedBox.shrink();
    }

    return AppLabelValueWidget(
      label: context.localization.supportLink,
      valueWidget: AppContactBassWidget(
        text: supportLink,
        imagePath: null,
        onWidgetTap: () {
          AppLauncherUtils.launchInBrowser(
            supportLink,
          );
        },
        withMarginBottom: false,
      ),
    );
  }
}
