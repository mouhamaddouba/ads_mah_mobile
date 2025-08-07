import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/field_index_provider.dart';
import '../../providers/fields_list_view_models_provider.dart';
import '../field_widget.dart';

class FieldsListView extends ConsumerWidget {
  const FieldsListView({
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

    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: ClampingScrollPhysics(),
      itemCount: viewModels.length,
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        return ProviderScope(
          overrides: [
            fieldIndexProvider.overrideWithValue(
              index,
            ),
          ],
          child: const FieldWidget(),
        );
      },
      separatorBuilder: (
        BuildContext context,
        int index,
      ) {
        return Gap(
          AppDimensions.marginOrPadding10,
        );
      },
    ).addMargin(
      bottom: AppDimensions.marginOrPadding16,
    );
  }
}
