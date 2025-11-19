import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/ad_spec_widget_index_provider.dart';
import 'providers/ad_specs_controller_provider.dart';
import 'widgets/ad_spec_widget.dart';

class AdSpecsContent extends ConsumerWidget {
  const AdSpecsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        viewModels.length,
        (
          int index,
        ) =>
            ProviderScope(
          overrides: [
            adSpecWidgetIndexProvider.overrideWithValue(
              index,
            ),
          ],
          child: const AdSpecWidget(),
        ),
      ),
    );
  }
}