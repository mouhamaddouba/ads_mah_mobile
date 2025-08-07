class FavoritesItem {
  final String id;
  final String name;

  FavoritesItem({
    required this.id,
    required this.name,
  });

  factory FavoritesItem.defaultObj() => FavoritesItem(
        id: '',
        name: '',
      );

  factory FavoritesItem.fromJson(
    Map<String, dynamic> json,
  ) =>
      FavoritesItem(
        id: json['id'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
      };
}
