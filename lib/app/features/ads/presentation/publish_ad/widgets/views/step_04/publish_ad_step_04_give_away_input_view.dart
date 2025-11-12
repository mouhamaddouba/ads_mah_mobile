import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_switch_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep04GiveAwayInputView extends ConsumerWidget {
  const PublishAdStep04GiveAwayInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isGiveAway = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.isGiveAway,
      ),
    );

    return AppSwitchWidget(
      // isEnabled: isAllowedToEdit,
      initialValue: isGiveAway,
      text: context.localization.donationGiveAway,
      onChanged: (
        bool value,
      ) {
        final controller = ref.read(
          publishAdControllerProvider.notifier,
        );
        final ad = ref
            .read(
              publishAdControllerProvider,
            )
            .ad;
        controller.updateAd(
          ad: ad.copyWith(
            isGiveAway: value,
            price: '',
          ),
        );
      },
    );
  }
}