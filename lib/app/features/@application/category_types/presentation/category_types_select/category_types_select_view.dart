import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/category_type.dart';
import 'category_types_select_content.dart';
import 'providers/category_types_select_controller_provider.dart';

class CategoryTypesSelectView extends ConsumerStatefulWidget {
  final void Function(
    CategoryType categoryType,
  )? onSelect;
  final bool? isPrimary;

  const CategoryTypesSelectView({
    super.key,
    required this.onSelect,
    required this.isPrimary,
  });

  @override
  ConsumerState<CategoryTypesSelectView> createState() => _CategoryTypesSelectViewState();
}

class _CategoryTypesSelectViewState extends ConsumerState<CategoryTypesSelectView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          categoryTypesSelectControllerProvider.notifier,
        );
        controller.afterViewReady(
          isPrimary: widget.isPrimary,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              icon: AppIconWidget(
                iconData: Icons.wifi_off_rounded,
                color: AppColors.red01,
              ),
              message: context.localization.noInternet,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () async {
                context.pop();
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return CategoryTypesSelectContent(
      onSelect: (
        CategoryType categoryType,
      ) {
        widget.onSelect?.call(
          categoryType,
        );
      },
    );
  }
}
