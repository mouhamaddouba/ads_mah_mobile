import '../../../data/models/remote/response/fields_get_all_response_dto.dart';
import '../field.dart';

extension FieldsGetAllResponseDtoExtensions on FieldsGetAllResponseDto {
  Field get toDomain => Field(
        id: id,
      );
}

extension FieldsGetAllResponseDtoListExtensions on List<FieldsGetAllResponseDto> {
  List<Field> get toDomainList => map(
        (item) => item.toDomain,
      ).toList();
}
