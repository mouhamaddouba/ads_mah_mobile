import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/view/addresses_upsert_sheet_content_view.dart';

class AddressesUpsertSheetContent extends ConsumerWidget {
  const AddressesUpsertSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AddressesUpsertSheetContentView();
  }
}
