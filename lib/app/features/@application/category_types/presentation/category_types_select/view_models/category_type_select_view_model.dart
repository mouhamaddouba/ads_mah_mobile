import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/category_type.dart';

class CategoryTypeSelectViewModel extends MockViewModel<CategoryTypeSelectViewModel> {
  final CategoryType data;
  final bool isSelected;

  CategoryTypeSelectViewModel({
    required this.data,
    required this.isSelected,
  });

  @override
  CategoryTypeSelectViewModel createDefaultObj() => CategoryTypeSelectViewModel.defaultObj();

  factory CategoryTypeSelectViewModel.defaultObj() => CategoryTypeSelectViewModel(
        data: CategoryType.defaultObj(),
        isSelected: true,
      );

  CategoryTypeSelectViewModel copyWith({
    CategoryType? data,
    bool? isSelected,
  }) =>
      CategoryTypeSelectViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
