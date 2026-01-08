import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../domain/entities/ad.dart';
import '../ad_contact_controller.dart';
import '../ui/ad_contact_ui_state.dart';

final adContactControllerProvider = NotifierProvider.family
    .autoDispose<AdContactController, AdContactUiState, Ad>(
      () => AdContactController(),
    );
