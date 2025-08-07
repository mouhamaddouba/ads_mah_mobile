class FieldsGetAllResponseDto {
  final String id;

  const FieldsGetAllResponseDto({
    required this.id,
  });

  factory FieldsGetAllResponseDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return FieldsGetAllResponseDto(
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
    };
  }
}
