import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/security_controller_provider.dart';
import '../security_section_card_widget.dart';
import 'password_change/security_password_change_view.dart';

class SecurityPasswordSectionView extends ConsumerWidget {
  const SecurityPasswordSectionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final formattedPasswordUpdatedAt = ref.watch(
      securityControllerProvider.select(
        (value) => value.formattedPasswordUpdatedAt,
      ),
    );

    final passwordLastUpdatedSinceColor = ref.read(
      securityControllerProvider.select(
        (value) => value.passwordLastUpdatedSinceColor,
      ),
    );

    final passwordLastUpdatedSinceIcon = ref.read(
      securityControllerProvider.select(
        (value) => value.passwordLastUpdatedSinceIcon,
      ),
    );

    final isDoingOperation = ref.watch(
      securityControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    return SecuritySectionCardWidget(
      icon: passwordLastUpdatedSinceIcon,
      iconColor: passwordLastUpdatedSinceColor,
      iconBackground: passwordLastUpdatedSinceColor.applyOpacity(
        value: 0.25,
      ),
      title: context.localization.password,
      content: AppTextWidget(
        context.localization.lastUpdatedSince,
        // textColor: context.theme.colorScheme.primary,
        fontWeight: FontWeight.w400,
        fontSize: AppDimensions.fontSize16,
        children: [
          AppTextWidget(
            '  $formattedPasswordUpdatedAt',
            // textColor: context.theme.colorScheme.primary,
            fontWeight: FontWeight.w800,
            fontSize: AppDimensions.fontSize16,
          )
        ],
      ),
      onTap: isDoingOperation
          ? null
          : () async {
              await context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                onClose: () {},
                content: const SecurityPasswordChangeView(),
              );
            },
    );
  }
}