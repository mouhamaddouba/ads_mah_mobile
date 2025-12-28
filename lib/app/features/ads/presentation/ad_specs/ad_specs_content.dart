import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/ad_spec_widget_view_model_provider.dart';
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
        ) {
          if (viewModels[index].data.value.isNullOrEmpty) {
            return const SizedBox.shrink();
          }

          return ProviderScope(
            overrides: [
              adSpecWidgetViewModelProvider.overrideWithValue(
                viewModels[index],
              ),
            ],
            child: const AdSpecWidget().addMargin(
              top: index == 0 ? AppDimensions.zero : AppDimensions.marginOrPadding10,
            ),
          );
        },
      ),
    );
  }
}