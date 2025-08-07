import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../addresses_upsert_sheet_controller.dart';
import '../ui/addresses_upsert_sheet_ui_state.dart';

final addressesUpsertSheetControllerProvider = NotifierProvider.autoDispose<AddressesUpsertSheetController, AddressesUpsertSheetUiState>(
  () {
    return AddressesUpsertSheetController();
  },
);
