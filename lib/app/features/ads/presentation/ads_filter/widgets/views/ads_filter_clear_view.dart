import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_filter_controller_provider.dart';

class AdsFilterClearView extends ConsumerWidget {
  const AdsFilterClearView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppButtonWidget(
      text: context.localization.clear,
      textColor: context.theme.colorScheme.onSurface,
      color: context.theme.colorScheme.secondary,
      isGradient: false,
      onPressed: () {
        final controller = ref.read(
          adsFilterControllerProvider.notifier,
        );
        controller.clear();
      },
    );
  }
}