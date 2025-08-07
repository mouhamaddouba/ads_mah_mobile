class ReviewsItemDto {
  final String id;
  final String name;

  ReviewsItemDto({
    required this.id,
    required this.name,
  });

  factory ReviewsItemDto.defaultObj() => ReviewsItemDto(
        id: '',
        name: '',
      );

  factory ReviewsItemDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      ReviewsItemDto(
        id: json['id'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
      };
}
