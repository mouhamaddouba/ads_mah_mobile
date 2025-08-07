import 'dart:core';

class CategoriesItemDto {
  final String id;
  final String? uniqueName;
  final int level;
  final String? name;

  CategoriesItemDto({
    required this.id,
    required this.uniqueName,
    required this.level,
    required this.name,
  });

  factory CategoriesItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CategoriesItemDto(
      id: json['id'] ?? '',
      uniqueName: json['uniqueName'],
      level: json['level'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uniqueName': uniqueName,
      'level': level,
      'name': name,
    };
  }
}
