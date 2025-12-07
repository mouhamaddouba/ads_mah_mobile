import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_type_enum.dart';
import '../../core/values/enums/ads_sort_type_enum.dart';
import 'ads_filter_content.dart';
import 'providers/ads_filter_controller_provider.dart';

class AdsFilterView extends ConsumerStatefulWidget {
  final void Function(
    int offset,
    Category? category,
    AdTypeEnum adType,
    AdsSortTypeEnum sortType,
    double? minPrice,
    double? maxPrice,
  )? onSearch;

  const AdsFilterView({
    super.key,
    this.onSearch,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdsFilterViewState();
}

class _AdsFilterViewState extends ConsumerState<AdsFilterView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          adsFilterControllerProvider.notifier,
        );
        await controller.afterViewReady(
          onSearch: widget.onSearch,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
              },
            );
          },
          onSuccess: (
            String message,
          ) async {},
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AdsFilterContent();
  }
}