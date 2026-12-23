import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/ads_filter_options_type_enum.dart';
import '../../ads_filter/providers/ads_filter_controller_provider.dart';
import '../providers/ads_search_controller_provider.dart';
import 'views/ads_search_ads_filter_view.dart';

/// Opens the filter as a tall paper sheet over the search results.
Future<void> showAdsSearchFilterSheet({
  required BuildContext context,
  required WidgetRef ref,
}) async {
  final isLoadingCategories = ref.read(
    adsSearchControllerProvider.select(
      (value) => value.adsFilterData.isLoadingCategories,
    ),
  );
  if (isLoadingCategories) return;

  ref.read(adsFilterControllerProvider.notifier).updateCurrentFilterOptions(
        currentFilterOptions: AdsFilterOptionsTypeEnum.root,
      );

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.32),
    builder: (context) => const AdsSearchFilterSheetFrame(
      child: AdsSearchAdsFilterView(),
    ),
  );
}

/// Rounded paper frame with a grab handle, sized to most of the screen.
class AdsSearchFilterSheetFrame extends StatelessWidget {
  final Widget child;

  const AdsSearchFilterSheetFrame({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final height = MediaQuery.sizeOf(context).height * 0.88;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: scheme.onSurface.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            Expanded(child: Material(type: MaterialType.transparency, child: child)),
          ],
        ),
      ),
    );
  }
}
