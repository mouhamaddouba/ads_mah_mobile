import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/ad.dart';

class AdDetailsViewModel extends MockViewModel<AdDetailsViewModel> {
  final Ad data;

  AdDetailsViewModel({
    required this.data,
  });

  @override
  AdDetailsViewModel createDefaultObj() => AdDetailsViewModel.defaultObj();

  factory AdDetailsViewModel.defaultObj() => AdDetailsViewModel(
        data: Ad.defaultObj().copyWith(),
      );
}