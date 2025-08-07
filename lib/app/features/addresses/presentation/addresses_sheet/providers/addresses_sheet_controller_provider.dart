import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../addresses_sheet_controller.dart';
import '../ui/addresses_sheet_ui_state.dart';

final addressesSheetControllerProvider = NotifierProvider.autoDispose<AddressesSheetController, AddressesSheetUiState>(
  () {
    return AddressesSheetController();
  },
);
