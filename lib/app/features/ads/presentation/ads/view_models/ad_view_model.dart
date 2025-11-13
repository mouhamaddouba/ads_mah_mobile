import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/ad.dart';

class AdViewModel extends MockViewModel<AdViewModel> {
  final Ad data;

  AdViewModel({
    required this.data,
  });

  @override
  AdViewModel createDefaultObj() => AdViewModel.defaultObj();

  factory AdViewModel.defaultObj() => AdViewModel(
        data: Ad.defaultObj().copyWith(
            // Placeholder data when loading until real data reaches?
            ),
      );
}