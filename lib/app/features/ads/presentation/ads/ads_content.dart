import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/ad_index_provider.dart';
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
    final isLoadingCategories = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isLoadingCategories,
      ),
    );

    if (isLoadingCategories) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    return ListView.builder(
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        return ProviderScope(
          overrides: [
            adIndexProvider.overrideWithValue(
              index,
            ),
          ],
          child: const AdWidget(),
        );
      },
    );
  }
}