import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/mappers/info/phone_review_info_mappers.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/remote/users_item_dto.dart';

import '../../../data/models/local/users_item_entity.dart';
import '../user.dart';
import '../users_item.dart';

extension UsersItemEntityExtensions on UsersItemEntity {
  UsersItem get toDomain => UsersItem(
        id: id,
        nickName: nickName,
        email: email,
        countryCode: null,
        phoneNumber: phoneNumber,
        image: null,
        reviewInfo: ReviewInfo.defaultObj(),
      );
}

extension UsersItemResponseDtoExtensions on UsersItemDto {
  UsersItem get toDomain => UsersItem(
        id: id,
        nickName: nickName,
        email: email,
        countryCode: countryCode,
        phoneNumber: phoneNumber,
        image: image?.toDomain,
        reviewInfo: reviewInfo.toDomain,
      );
}

extension UsersItemExtensions on UsersItem {
  UsersItemEntity get toEntity => UsersItemEntity(
        id: id,
        nickName: nickName,
        email: email,
        phoneNumber: phoneNumber,
        createdAt: DateTime.now().toUtc(),
        updatedAt: null,
        deletedAt: null,
        createdById: null,
        updatedById: null,
        deletedById: null,
        isVisible: true,
        displayOrder: 0,
      );

  UsersItemDto get toDto => UsersItemDto(
        id: id,
        nickName: nickName,
        email: email,
        countryCode: countryCode,
        phoneNumber: phoneNumber,
        image: image?.toDto,
        reviewInfo: reviewInfo.toDto,
      );

  User get toUser => User(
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
        image: image,
        info: null,
      );
}

extension UsersItemEntityListExtensions on List<UsersItemEntity> {
  List<UsersItem> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension UsersItemResponseDtoListExtensions on List<UsersItemDto> {
  List<UsersItem> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
