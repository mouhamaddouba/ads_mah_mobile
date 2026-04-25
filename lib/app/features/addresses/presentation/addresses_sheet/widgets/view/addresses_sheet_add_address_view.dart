import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/domain/entities/address.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../addresses_upsert_sheet/addresses_upsert_sheet_view.dart';
import '../../providers/addresses_sheet_controller_provider.dart';

class AddressesSheetAddAddressView extends ConsumerWidget {
  const AddressesSheetAddAddressView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return FloatingActionButton(
      isExtended: false,
      mini: true,
      child: AppIconWidget(
        iconData: Icons.add,
        color: context.theme.colorScheme.onPrimary,
      ),
      onPressed: () async {
        final result = await context.showAppModalBottomSheet(
          widget: AddressesUpsertSheetView(
            address: Address.defaultObj(),
          ),
        );

        final controller = ref.read(
          addressesSheetControllerProvider.notifier,
        );
        controller.refresh(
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
}
