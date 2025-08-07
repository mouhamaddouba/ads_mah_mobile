import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';
import '../../../domain/entities/review.dart';

class ReviewViewModel extends MockViewModel<ReviewViewModel> {
  final Review data;
  final bool canDelete;

  ReviewViewModel({
    required this.data,
    required this.canDelete,
  });

  @override
  ReviewViewModel createDefaultObj() => ReviewViewModel.defaultObj();

  factory ReviewViewModel.defaultObj() => ReviewViewModel(
        data: Review.defaultObj().copyWith(
          comment: AppConstants.defaultLongString,
          createdAt: DateTime.now(),
        ),
        canDelete: false,
      );
}
