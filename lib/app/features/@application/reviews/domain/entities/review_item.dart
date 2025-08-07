class ReviewsItem {
  final String id;
  final String name;

  ReviewsItem({
    required this.id,
    required this.name,
  });

  factory ReviewsItem.defaultObj() => ReviewsItem(
        id: '',
        name: '',
      );

  factory ReviewsItem.fromJson(
    Map<String, dynamic> json,
  ) =>
      ReviewsItem(
        id: json['id'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
      };
}
