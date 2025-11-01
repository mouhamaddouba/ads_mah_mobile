import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SecurityTwoFactorAuthenticationStep03View extends StatelessWidget {
  const SecurityTwoFactorAuthenticationStep03View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      children: [
        // Image
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final appAssets = ref.read(
              appAssetsProvider,
            );

            return AppImageWidget(
              path: appAssets.pincode,
              width: AppDimensions.width100,
              height: AppDimensions.height100,
            );
          },
        ),
      ],
    );
  }
}