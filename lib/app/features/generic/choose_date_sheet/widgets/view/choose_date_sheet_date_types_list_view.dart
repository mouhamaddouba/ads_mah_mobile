import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/choose_date_sheet_controller_provider.dart';
import '../../providers/choose_date_sheet_index_provider.dart';
import '../../view_model/date_type_view_model.dart';
import '../date_type_widget.dart';

class ChooseDateSheetDateTypesListView extends ConsumerWidget {
  const ChooseDateSheetDateTypesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      chooseDateSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    return Wrap(
      alignment: WrapAlignment.start,
      spacing: AppDimensions.marginOrPadding10,
      runSpacing: AppDimensions.marginOrPadding10,
      children: viewModels.mapIndexed(
        (
          int index,
          DateTypeViewModel contentType,
        ) {
          return ProviderScope(
            overrides: [
              chooseDateSheetIndexProvider.overrideWithValue(
                index,
              ),
            ],
            child: const DateTypeWidget(),
          );
        },
      ).toList(),
    );
  }
}
