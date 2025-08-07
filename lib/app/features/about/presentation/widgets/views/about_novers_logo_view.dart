import 'package:ads_mah_mobile/app/core/themes/providers/theme_mode_name_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AboutNoversLogoView extends ConsumerWidget {
  const AboutNoversLogoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    return Consumer(
      builder: (
        BuildContext context,
        WidgetRef ref,
        Widget? child,
      ) {
        final themeModeName = ref.read(
          themeModeNameProvider,
        );

        return AppImageWidget(
          path: appAssets.noversLogo(
            themeModeName: themeModeName,
          ),
          width: double.infinity,
          height: AppDimensions.height70,
        );
      },
    );
  }
}
