class CategoryTypesItemDto {
  final String id;
  final String? uniqueName;
  final String? name;

  CategoryTypesItemDto({
    required this.id,
    this.uniqueName,
    this.name,
  });

  factory CategoryTypesItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return CategoryTypesItemDto(
      id: json['id'],
      uniqueName: json['uniqueName'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uniqueName': uniqueName,
      'name': name,
    };
  }
}
