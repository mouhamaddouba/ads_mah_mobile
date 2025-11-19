import 'package:ads_mah_mobile/app/features/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec.dart';

class AdSpec {
  final CategorySpec categorySpec;
  final String value;

  const AdSpec({
    required this.categorySpec,
    required this.value,
  });

  AdSpec.defaultObj()
      : this(
          categorySpec: SelectableCategorySpec.defaultObj(),
          value: '',
        );

  factory AdSpec.fromJson(
    Map<String, dynamic> json,
  ) {
    final categorySpecMap = json['categorySpec'] as Map<String, dynamic>;
    final categorySpec = CategorySpec.fromJson(
      categorySpecMap,
    );

    return AdSpec(
      categorySpec: categorySpec,
      value: json['value'] as String,
    );
  }

  AdSpec copyWith({
    CategorySpec? categorySpec,
    String? value,
  }) =>
      AdSpec(
        categorySpec: categorySpec ?? this.categorySpec,
        value: value ?? this.value,
      );

  @override
  String toString() {
    return '$categorySpec $value';
  }
}