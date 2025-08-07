import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/description_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/pricing_entity.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/local/user_entity.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/local/users_item_entity.dart';

import '../../../features/medias/data/models/local/media_entity.dart';
import '../../../features/notifications/data/models/local/notification_entity.dart';
import 'app_hive_type_id_constants.dart';

enum AppHiveAdapterEnum {
  ///region Base
  baseAdapter(
    entityName: 'BaseEntity',
    boxName: 'BaseBox',
    typeTypeId: AppHiveTypeIdConstants.baseTypeId,
    type: BaseEntity,
  ),

  ///endregion Base

  ///region Shared
  descriptionAdapter(
    entityName: 'DescriptionEntity',
    boxName: 'DescriptionBox',
    typeTypeId: AppHiveTypeIdConstants.descriptionTypeId,
    type: DescriptionEntity,
  ),
  pricingAdapter(
    entityName: 'PricingEntity',
    boxName: 'PricingBox',
    typeTypeId: AppHiveTypeIdConstants.pricingTypeId,
    type: PricingEntity,
  ),

  ///endregion Shared

  ///region Users
  userAdapter(
    entityName: 'UserEntity',
    boxName: 'UserBox',
    typeTypeId: AppHiveTypeIdConstants.userTypeId,
    type: UserEntity,
  ),
  usersItemAdapter(
    entityName: 'UsersItemEntity',
    boxName: 'UsersItemBox',
    typeTypeId: AppHiveTypeIdConstants.usersItemTypeId,
    type: UsersItemEntity,
  ),

  ///endregion Users

  ///region Categories

  ///endregion Categories

  ///region Notifications
  notificationAdapter(
    entityName: 'NotificationEntity',
    boxName: 'NotificationBox',
    typeTypeId: AppHiveTypeIdConstants.notificationTypeId,
    type: NotificationEntity,
  ),

  ///endregion Notifications

  ///region Media
  mediaAdapter(
    entityName: 'MediaEntity',
    boxName: 'MediaBox',
    typeTypeId: AppHiveTypeIdConstants.mediaTypeId,
    type: MediaEntity,
  ),

  ///endregion Media

  ;

  final String entityName;
  final String boxName;
  final int typeTypeId;
  final Type type;

  const AppHiveAdapterEnum({
    required this.entityName,
    required this.boxName,
    required this.typeTypeId,
    required this.type,
  });

  factory AppHiveAdapterEnum.fromEntityName({
    required String entityName,
  }) =>
      AppHiveAdapterEnum.values.firstWhere(
        (element) => element.entityName == entityName,
      );

  factory AppHiveAdapterEnum.fromBoxName({
    required String boxName,
  }) =>
      AppHiveAdapterEnum.values.firstWhere(
        (element) => element.boxName == boxName,
      );

  static List<AppHiveAdapterEnum> get all => [
        baseAdapter,
        descriptionAdapter,
        pricingAdapter,
        userAdapter,
        usersItemAdapter,
        notificationAdapter,
        mediaAdapter,
      ];
}
