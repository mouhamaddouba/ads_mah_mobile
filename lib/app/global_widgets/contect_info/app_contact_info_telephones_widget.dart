import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_contact_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_contact_bass_widget.dart';

class AppContactInfoTelephonesWidget extends ConsumerWidget {
  final ContactInfo? contactInfo;

  const AppContactInfoTelephonesWidget({
    super.key,
    required this.contactInfo,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final telephones = contactInfo?.telephones ?? [];

    if (telephones.isEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Telephones
        for (final telephone in telephones)
          SizedBox(
            width: context.width,
            child: AppContactBassWidget(
              text: telephone.text,
              imagePath: AppContactEnum.getIcon(
                platform: AppConstants.phoneNumber,
              ),
              onWidgetTap: () {
                AppLauncherUtils.launchPhone(
                  telephone.text,
                );
              },
              isExpanded: false,
            ),
          ),
      ],
    );
  }
}
