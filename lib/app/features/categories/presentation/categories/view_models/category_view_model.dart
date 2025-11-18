import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/category.dart';

class CategoryViewModel extends MockViewModel<CategoryViewModel> {
  final Category data;

  CategoryViewModel({
    required this.data,
  });

  @override
  CategoryViewModel createDefaultObj() => CategoryViewModel.defaultObj();

  factory CategoryViewModel.defaultObj() => CategoryViewModel(
        data: Category.defaultObj().copyWith(
          title: AppConstants.defaultShortString,
        ),
      );
}