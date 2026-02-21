import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_switch_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep05GiveAwayInputView extends ConsumerWidget {
  const PublishAdStep05GiveAwayInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isGiveAway = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isGiveAway,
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
        controller.updateGiveAway(
          isGiveAway: value,
        );
      },
    );
  }
}