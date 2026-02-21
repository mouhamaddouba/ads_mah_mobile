class AdAddressItem {
  final int id;
  final String name;

  const AdAddressItem({
    required this.id,
    required this.name,
  });

  factory AdAddressItem.fromJson(Map<String, dynamic> json) => AdAddressItem(
        id: json['id'] as int,
        name: json['name'] as String,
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
