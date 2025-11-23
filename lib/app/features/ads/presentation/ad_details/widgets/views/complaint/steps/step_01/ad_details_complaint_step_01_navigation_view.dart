import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdDetailsComplaintStep01NavigationView extends ConsumerWidget {
  const AdDetailsComplaintStep01NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // Next
    return AppButtonWidget(
      text: context.localization.next,
      isGradient: false,
      // disabled: ,
      onPressed: () async {
        final controller = ref.read(
          adDetailsControllerProvider.notifier,
        );
        await controller.step01Next();
      },
    );
  }
}