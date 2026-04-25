import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_upsert_sheet/providers/addresses_upsert_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../global_widgets/app_default_dialog_widget.dart';

class AddressesUpsertSheetSubmitView extends ConsumerWidget {
  const AddressesUpsertSheetSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppDimensions.marginOrPadding16,
      ),
      child: AppButtonWidget(
        text: context.localization.save,
        isGradient: true,
        onPressed: () async {
          final controller = ref.read(
            addressesUpsertSheetControllerProvider.notifier,
          );
          final address = ref.watch(
            addressesUpsertSheetControllerProvider.select(
              (value) => value.address,
            ),
          );

          await controller.upsert(
            address: address,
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
            onSuccess: (String message) {
              context.showAlertDialog(
                message: message,
                dialogTypeEnum: DialogTypeEnum.success,
                textOk: context.localization.ok,
                onOk: () {
                  context.pop();
                  context.pop();
                },
              );
            },
          );
        },
      ),
    );
  }
}
