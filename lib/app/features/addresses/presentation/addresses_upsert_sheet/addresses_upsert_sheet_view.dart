import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_upsert_sheet/providers/addresses_upsert_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_upsert_sheet/widgets/view/addresses_upsert_sheet_header_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/address.dart';
import 'addresses_upsert_sheet_content.dart';

class AddressesUpsertSheetView extends ConsumerStatefulWidget {
  final Address address;

  const AddressesUpsertSheetView({
    super.key,
    required this.address,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FiltersSheetViewState();
}

class _FiltersSheetViewState extends ConsumerState<AddressesUpsertSheetView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          addressesUpsertSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          address: widget.address,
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
      header: AddressesUpsertSheetHeaderView(),
      content: AddressesUpsertSheetContent(),
    );
  }
}
