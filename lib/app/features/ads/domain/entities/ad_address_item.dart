import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';

class AdAddressItem {
  final int id;
  final String name;

  const AdAddressItem({
    required this.id,
    required this.name,
  });

  factory AdAddressItem.fromJson(Map<String, dynamic> json) => AdAddressItem(
        id: AppJsonUtils.asInt(json['id']) ?? -1,
        name: AppJsonUtils.asString(json['name']) ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };

  @override
  String toString() => 'AdAddressItem(id: $id, name: $name)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AdAddressItem && runtimeType == other.runtimeType && id == other.id && name == other.name;

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
