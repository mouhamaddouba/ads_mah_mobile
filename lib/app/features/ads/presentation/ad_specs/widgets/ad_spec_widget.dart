import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ad_spec_widget_index_provider.dart';
import '../providers/ad_specs_controller_provider.dart';

class AdSpecWidget extends ConsumerWidget {
  const AdSpecWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.watch(
      appAssetsProvider,
    );

    final isLoadingAdSpecViewModels = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.isLoadingAdSpecViewModels,
      ),
    );

    final index = ref.watch(
      adSpecWidgetIndexProvider,
    );

    final viewModels = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];

    return AppSkeletonizerWidget(
        isLoading: isLoadingAdSpecViewModels,
        child: Column(
          children: [
            // Continue
          ],
        ));
  }
}