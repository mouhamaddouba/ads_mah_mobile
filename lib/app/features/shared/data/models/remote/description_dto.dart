class DescriptionDto {
  final String? brief;
  final String? full;

  DescriptionDto({
    required this.brief,
    required this.full,
  });

  factory DescriptionDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      DescriptionDto(
        brief: json['brief'],
        full: json['full'],
      );
}
