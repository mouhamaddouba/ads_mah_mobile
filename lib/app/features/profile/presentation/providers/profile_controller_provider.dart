import 'package:ads_mah_mobile/app/features/profile/presentation/ui/profile_ui_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../profile_controller.dart';

final profileControllerProvider = NotifierProvider.autoDispose<ProfileController, ProfileUiState>(
  () {
    return ProfileController();
  },
);
