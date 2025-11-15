import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CategoriesContent extends ConsumerWidget {
  const CategoriesContent({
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

    return Placeholder();
  }
}