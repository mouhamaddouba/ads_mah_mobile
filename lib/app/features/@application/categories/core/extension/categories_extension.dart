import '../../domain/entities/category.dart';

extension CategoriesListExtension on List<Category> {
  List<String> get ids => map(
        (element) => element.id,
      ).toList();
}
