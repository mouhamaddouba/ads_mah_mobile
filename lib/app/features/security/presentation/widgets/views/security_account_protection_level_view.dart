import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/security_protection_level_name_provider.dart';
import '../../providers/security_controller_provider.dart';

class SecurityAccountProtectionLevelView extends ConsumerWidget {
  const SecurityAccountProtectionLevelView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final accountProtectionLevel = ref.watch(
      securityControllerProvider.select(
        (value) => value.accountProtectionLevel,
      ),
    );

    final protectionLevelName = ref.read(
      securityProtectionLevelNameProvider(
        accountProtectionLevel,
      ),
    );

    final accountProtectionLevelIcon = ref.read(
      securityControllerProvider.select(
        (value) => value.accountProtectionLevelIcon,
      ),
    );

    final accountProtectionLevelColor = ref.read(
      securityControllerProvider.select(
        (value) => value.accountProtectionLevelColor,
      ),
    );

    return Column(
      children: [
        // Icon
        AppIconWidget(
          iconData: accountProtectionLevelIcon,
          size: AppDimensions.iconSize50,
          color: accountProtectionLevelColor,
          withBackground: true,
          backgroundRadius: AppDimensions.radius100,
          backgroundSize: AppDimensions.radius100,
          backgroundColor: AppColors.fillingSecondary,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Text
        AppTextWidget(
          '${context.localization.accountProtectionLevel} ',
          fontSize: AppDimensions.fontSize20,
          textColor: context.theme.textTheme.titleMedium!.color,
          children: [
            AppTextWidget(
              protectionLevelName,
              fontSize: AppDimensions.fontSize20,
              fontWeight: FontWeight.w800,
              textColor: accountProtectionLevelColor,
            ),
          ],
        ),
      ],
    );
  }
}