import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/ad_spec.dart';

class AdSpecViewModel extends MockViewModel<AdSpecViewModel> {
  final AdSpec data;

  AdSpecViewModel({
    required this.data,
  });

  @override
  AdSpecViewModel createDefaultObj() => AdSpecViewModel.defaultObj();

  factory AdSpecViewModel.defaultObj() => AdSpecViewModel(
        data: AdSpec.defaultObj().copyWith(),
      );
}