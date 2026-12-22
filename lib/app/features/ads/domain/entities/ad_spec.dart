import 'package:ads_mah_mobile/app/features/categories/domain/entities/category_spec.dart';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';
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
    final categorySpec = () {
      final categorySpecMap = json['categorySpec'] as Map<String, dynamic>?;
      if (categorySpecMap != null) {
        return CategorySpec.fromJson(
          categorySpecMap,
        );
      }

      // Fallback (Must exist) (dangerous)
      final categorySpecId = AppJsonUtils.asInt(json['categorySpecId']) ?? -1;

      return SelectableCategorySpec.defaultObj().copyWith(
        id: categorySpecId,
      );
    }();

    return AdSpec(
      categorySpec: categorySpec,
      value: AppJsonUtils.asString(json['value']) ?? '',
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
    return 'AdSpec($categorySpec $value)';
  }
}