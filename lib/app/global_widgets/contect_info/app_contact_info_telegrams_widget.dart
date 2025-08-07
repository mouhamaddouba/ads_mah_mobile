import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_contact_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_contact_bass_widget.dart';

class AppContactInfoTelegramsWidget extends ConsumerWidget {
  final ContactInfo? contactInfo;

  const AppContactInfoTelegramsWidget({
    super.key,
    required this.contactInfo,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final telegrams = contactInfo?.telegrams ?? [];

    if (telegrams.isEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Telegrams
        for (final telegram in telegrams)
          AppContactBassWidget(
            text: telegram,
            imagePath: AppContactEnum.getIcon(
              platform: AppContactEnum.telegram.platform,
            ),
            onWidgetTap: () {
              AppLauncherUtils.launchInBrowser(
                telegram,
              );
            },
            isExpanded: false,
          ),
      ],
    );
  }
}
