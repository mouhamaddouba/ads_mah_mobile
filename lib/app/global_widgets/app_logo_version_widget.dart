import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:ads_mah_mobile/app/providers/app_version_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_assets_provider.dart';
import 'app_image_widget.dart';

class AppLogoVersionWidget extends ConsumerWidget {
  final Color? color;
  final bool withVersion;
  final bool withName;

  const AppLogoVersionWidget({
    super.key,
    this.color,
    this.withVersion = true,
    this.withName = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Logo
        AppContainerWidget(
          color: Colors.transparent,
          height: AppDimensions.logoHeight,
          width: AppDimensions.logoWidth,
          child: AppImageWidget(
            path: isDarkMode ? appAssets.logoColored : appAssets.logoColored,
            // path: isDarkMode ? appAssets.logoWhite : appAssets.logoColored,
            color: color,
          ),
        ),

        // Name
        if (withName)
          Padding(
            padding: const EdgeInsetsDirectional.only(
              top: AppDimensions.marginOrPadding06,
            ),
            child: AppTextWidget(
              context.localization.appName,
              textAlign: TextAlign.center,
              textColor: color ?? context.theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
              fontSize: AppDimensions.fontSize32,
            ),
          ),

        // Version
        if (withVersion)
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final version = ref.watch(
                appVersionProvider,
              );

              return Padding(
                padding: const EdgeInsetsDirectional.only(
                  top: AppDimensions.marginOrPadding06,
                ),
                child: AppAsyncValueWidget(
                  value: version,
                  data: (String data) {
                    return AppTextWidget(
                      '${context.localization.version} $data',
                      textAlign: TextAlign.center,
                      textColor: color ?? context.theme.textTheme.titleSmall!.color,
                      fontWeight: FontWeight.w700,
                    );
                  },
                ),
              );
            },
          ),
      ],
    );
  }
}