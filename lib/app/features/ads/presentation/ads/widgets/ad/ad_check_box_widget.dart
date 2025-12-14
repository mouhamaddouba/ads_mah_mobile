import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_check_box_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdCheckBoxWidget extends ConsumerWidget {
  final int id;

  const AdCheckBoxWidget({
    super.key,
    required this.id,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isAdSelected = ref.watch(
      adsControllerProvider.select(
        (value) {
          if (value.isAllAdsSelected) {
            return true;
          }

          return value.isAdSelected(
            id: id,
          );
        },
      ),
    );

    return AppCustomCheckBoxWidget(
      value: isAdSelected,
      onPressed: () {
        final controller = ref.read(
          adsControllerProvider.notifier,
        );
        controller.toggleSelectAd(
          id: id,
        );
      },
    );
  }
}