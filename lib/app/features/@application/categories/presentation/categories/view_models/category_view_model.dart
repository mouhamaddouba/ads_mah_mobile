import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../../../categories/domain/entities/category.dart';

class CategoryViewModel extends MockViewModel<CategoryViewModel> {
  final Category data;
  final bool isSelected;

  CategoryViewModel({
    required this.data,
    required this.isSelected,
  });

  @override
  CategoryViewModel createDefaultObj() => CategoryViewModel.defaultObj();

  factory CategoryViewModel.defaultObj() => CategoryViewModel(
        data: Category.defaultObj(),
        isSelected: false,
      );

  CategoryViewModel copyWith({
    Category? data,
    bool? isSelected,
  }) =>
      CategoryViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}