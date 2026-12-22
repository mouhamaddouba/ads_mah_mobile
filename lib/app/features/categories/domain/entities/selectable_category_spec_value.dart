import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';
class SelectableCategorySpecValue {
  final int? id;
  final String? value;
  final String? parentDependencySelectableCategorySpecValue;

  static const chooseSelectableCategorySpecValueObjId = -1;

  const SelectableCategorySpecValue({
    this.id,
    this.value,
    this.parentDependencySelectableCategorySpecValue,
  });

  const SelectableCategorySpecValue.defaultObj()
      : this(
          id: -1,
          value: '',
          parentDependencySelectableCategorySpecValue: '',
        );

  factory SelectableCategorySpecValue.chooseSelectableCategorySpecValueObj({
    required String title,
  }) =>
      SelectableCategorySpecValue(
        id: chooseSelectableCategorySpecValueObjId,
        value: title,
      );

  factory SelectableCategorySpecValue.fromJson(
    Map<String, dynamic> json,
  ) =>
      SelectableCategorySpecValue(
        id: AppJsonUtils.asInt(json['id']),
        value: AppJsonUtils.asString(json['value']),
        parentDependencySelectableCategorySpecValue: json['dependentSpecValue'] as String?,
      );

  @override
  String toString() {
    return 'SelectableCategorySpecValue($id $value)';
  }

  @override
  bool operator ==(
    Object other,
  ) =>
      identical(
        this,
        other,
      ) ||
      other is SelectableCategorySpecValue && id == other.id;

  @override
  int get hashCode => id.hashCode;
}