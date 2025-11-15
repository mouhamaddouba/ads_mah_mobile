import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../../../categories/domain/entities/category.dart';

class CategorySelectViewModel extends MockViewModel<CategorySelectViewModel> {
  final Category data;
  final bool isSelected;

  CategorySelectViewModel({
    required this.data,
    required this.isSelected,
  });

  @override
  CategorySelectViewModel createDefaultObj() => CategorySelectViewModel.defaultObj();

  factory CategorySelectViewModel.defaultObj() => CategorySelectViewModel(
        data: Category.defaultObj(),
        isSelected: false,
      );

  CategorySelectViewModel copyWith({
    Category? data,
    bool? isSelected,
  }) =>
      CategorySelectViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}