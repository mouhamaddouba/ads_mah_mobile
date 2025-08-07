import 'package:ads_mah_mobile/app/features/@application/fields/core/constants/enum/field_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/field_index_provider.dart';
import '../providers/fields_list_view_models_provider.dart';

class FieldWidget extends ConsumerWidget {
  const FieldWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      fieldsListViewModelsProvider,
    );

    final index = ref.watch(
      fieldIndexProvider,
    );

    final viewModel = viewModels[index];
    final name = viewModel.name ?? '';
    final type = viewModel.type ?? '';
    final value = viewModel.value ?? '';
    final values = viewModel.values ?? [];

    final isMultiple = FieldTypeEnum.multiple.any(
      (element) => element == type,
    );

    final result = isMultiple
        ? values.join(
            "، ",
          )
        : value;

    return AppLabelValueWidget(
      label: name,
      value: result,
    );
  }
}
