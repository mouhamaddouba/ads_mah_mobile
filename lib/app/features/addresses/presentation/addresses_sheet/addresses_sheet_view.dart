import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/providers/addresses_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/widgets/view/addresses_sheet_header_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'addresses_sheet_content.dart';

class AddressesSheetView extends ConsumerStatefulWidget {
  final String id;

  const AddressesSheetView({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FiltersSheetViewState();
}

class _FiltersSheetViewState extends ConsumerState<AddressesSheetView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          addressesSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          id: widget.id,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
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
    return const AppBottomSheetTemplateWidget(
      header: AddressesSheetHeaderView(),
      content: AddressesSheetContent(),
    );
  }
}
