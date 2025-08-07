import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';

import '../../../data/models/local/user_entity.dart';
import '../../../data/models/remote/response/users_get_all_items_response_dto.dart';
import '../user.dart';
import '../users_item.dart';

extension UsersGetAllItemsDtoExtensions on UsersGetAllItemsResponseDto {
  User get toDomain => User(
        id: id,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        deletedAt: DateTime.now(),
        createdById: '',
        updatedById: '',
        deletedById: '',
        isVisible: false,
        displayOrder: 0,
        nickName: nickName,
        email: email,
        phoneNumber: phoneNumber,
        image: image?.toDomain,
        info: info,
      );
}

extension UserEntityExtensions on UserEntity {
  User get toDomain => User(
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        deletedAt: deletedAt,
        createdById: createdById,
        updatedById: updatedById,
        deletedById: deletedById,
        isVisible: isVisible,
        displayOrder: displayOrder,
        nickName: nickName,
        email: email,
        phoneNumber: phoneNumber,
        image: image?.toDomain,
        info: info,
      );
}

extension UserExtensions on User {
  UsersItem get toUserItem => UsersItem(
        id: id,
        nickName: nickName,
        email: email,
        countryCode: null,
        phoneNumber: phoneNumber,
        image: image,
        reviewInfo: ReviewInfo.defaultObj(),
      );
}

extension ListOrderItemDtoExtensions on List<UsersGetAllItemsResponseDto> {
  List<User> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension UserEntityListExtensions on List<UserEntity> {
  List<User> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
