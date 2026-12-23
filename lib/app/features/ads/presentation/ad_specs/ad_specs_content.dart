import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_scroll_reveal.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/ad_spec_widget_view_model_provider.dart';
import 'providers/ad_specs_controller_provider.dart';
import 'view_models/ad_spec_view_model.dart';
import 'widgets/ad_spec_widget.dart';

/// Specs as a two-column grid of tiles that settle in one after the other once the grid
/// scrolls into view.
class AdSpecsContent extends ConsumerWidget {
  static const _spacing = 10.0;

  const AdSpecsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.isLoadingAdSpecViewModels,
      ),
    );

    final viewModels = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final visible = isLoading ? const <AdSpecViewModel>[] : viewModels.where((viewModel) => !viewModel.data.value.isNullOrEmpty).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final tileWidth = (constraints.maxWidth - _spacing) / 2;
        return AppScrollReveal(
          builder: (context, revealed) => Wrap(
            spacing: _spacing,
            runSpacing: _spacing,
            children: [
              for (var index = 0; index < visible.length; index++)
                SizedBox(
                  width: tileWidth,
                  child: ProviderScope(
                    overrides: [
                      adSpecWidgetViewModelProvider.overrideWithValue(
                        visible[index],
                      ),
                    ],
                    child: !revealed
                        ? const Opacity(opacity: 0, child: AdSpecWidget())
                        : AppSettleIn(
                            index: index,
                            offsetY: 14,
                            child: const AdSpecWidget(),
                          ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
