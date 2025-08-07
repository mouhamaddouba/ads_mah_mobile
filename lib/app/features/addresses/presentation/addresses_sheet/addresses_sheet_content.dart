import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/providers/addresses_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../global_widgets/app_no_data_found_widget.dart';
import 'widgets/view/addresses_sheet_add_address_view.dart';
import 'widgets/view/addresses_sheet_list_view.dart';

class AddressesSheetContent extends ConsumerWidget {
  const AddressesSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Stack(
      children: [
        // List
        AddressesSheetListView(),

        // Add Address
        Align(
          alignment: AlignmentDirectional.bottomEnd,
          child: AddressesSheetAddAddressView(),
        ).addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
