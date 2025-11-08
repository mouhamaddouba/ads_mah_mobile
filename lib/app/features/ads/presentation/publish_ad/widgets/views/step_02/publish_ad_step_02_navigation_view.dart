import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PublishAdStep02NavigationView extends ConsumerWidget {
  const PublishAdStep02NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final leafCategory = ref.watch(
    //   publishAdControllerProvider.select(
    //     (value) => value.leafCategory,
    //   ),
    // );
    //
    // final isTitleValid = ref.watch(
    //   publishAdControllerProvider.select(
    //     (value) => value.ad.isTitleValid,
    //   ),
    // );
    //
    // final bool isLeafCategory = leafCategory != null;
    //
    // final isInputValid = isLeafCategory && isTitleValid;

    // Back (CHANGE THIS LATER TO PROPER ROW OF BACK AND NEXT FROM OTHER FILE)
    return AppButtonWidget(
      text: context.localization.back,
      isGradient: false,
      onPressed: () async {
        final controller = ref.read(
          publishAdControllerProvider.notifier,
        );
        await controller.step02Back();
      },
    );
  }
}