import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_address_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/addresses_upsert_sheet_controller_provider.dart';
import 'addresses_upsert_sheet_submit_view.dart';

class AddressesUpsertSheetContentView extends ConsumerWidget {
  const AddressesUpsertSheetContentView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      addressesUpsertSheetControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    final address = ref.read(
      addressesUpsertSheetControllerProvider.select(
        (value) => value.address,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Content
        Expanded(
          child: SingleChildScrollView(
            child: AppAddressInfoWidget(
              addressInfo: address.addressInfo,
              isEnabled: true,
              onChanged: (
                AddressInfo? value,
              ) {
                final controller = ref.read(
                  addressesUpsertSheetControllerProvider.notifier,
                );

                controller.updateAddressInfo(
                  value: value,
                );
              },
            ),
          ),
        ),

        // Submit
        AddressesUpsertSheetSubmitView(),
      ],
    );
  }
}
