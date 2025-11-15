import '../../../../categories/domain/entities/category.dart';

extension CategoriesListExtension on List<Category> {
  List<int> get ids => map(
        (element) => element.id,
      ).toList();
}