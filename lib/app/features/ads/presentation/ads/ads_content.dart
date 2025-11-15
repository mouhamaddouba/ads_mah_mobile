import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/ad_widget_index_provider.dart';
import 'widgets/ad_widget.dart';

class AdsContent extends ConsumerWidget {
  const AdsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdViewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.isLoadingAdViewModels,
      ),
    );

    if (isLoadingAdViewModels) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    return ListView.builder(
      itemCount: 10,
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        return ProviderScope(
          overrides: [
            adWidgetIndexProvider.overrideWithValue(
              index,
            ),
          ],
          child: const AdWidget(),
        );
      },
    );
  }
}