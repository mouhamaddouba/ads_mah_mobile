import 'package:ads_mah_mobile/app/core/utils/app_share_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/share_sheet/widgets/share_sheet_share_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/share_sheet_controller_provider.dart';

class ShareSheetContent extends ConsumerWidget {
  const ShareSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appUrls = ref.watch(
      shareSheetControllerProvider.select(
        (value) => value.appUrls,
      ),
    );

    if (appUrls == null) {
      return const SizedBox.shrink();
    }

    final appAssets = ref.read(
      appAssetsProvider,
    );

    final whatsappCondition = appUrls.whatsApp?.isNotEmpty ?? false;
    final telegramCondition = appUrls.telegram?.isNotEmpty ?? false;
    final googlePlayCondition = appUrls.googlePlay?.isNotEmpty ?? false;
    final appStoreCondition = appUrls.appStore?.isNotEmpty ?? false;

    return ListView(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      children: [
        // Whatsapp
        if (whatsappCondition)
          ShareSheetShareWidget(
            url: appUrls.whatsApp!,
            image: appAssets.whatsappImage,
            onTap: () {
              AppShareUtils.share(
                value: appUrls.whatsApp!,
              );
            },
          ),

        // Telegram
        if (telegramCondition)
          ShareSheetShareWidget(
            url: appUrls.telegram!,
            image: appAssets.telegramImage,
            onTap: () {
              AppShareUtils.share(
                value: appUrls.telegram!,
              );
            },
          ),

        // Google play
        if (googlePlayCondition)
          ShareSheetShareWidget(
            url: appUrls.googlePlay!,
            image: appAssets.googlePlayImage,
            onTap: () {
              AppShareUtils.share(
                value: appUrls.googlePlay!,
              );
            },
          ),

        // Appstore
        if (appStoreCondition)
          ShareSheetShareWidget(
            url: appUrls.appStore!,
            image: appAssets.appStoreImage,
            onTap: () {
              AppShareUtils.share(
                value: appUrls.appStore!,
              );
            },
          ),

        // Space
        if (whatsappCondition || telegramCondition || googlePlayCondition || appStoreCondition)
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
      ],
    );
  }
}
