import 'package:ads_mah_mobile/app/features/medias/data/models/local/media_entity.dart';
import 'package:ads_mah_mobile/app/features/notifications/data/models/local/notification_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/description_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/pricing_entity.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/local/user_entity.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/local/users_item_entity.dart';
import 'package:hive/hive.dart';

import 'app_hive_adapter_enum.dart';
import 'types/app_hive_types.dart';
import 'utils/app_hive_utils.dart';

abstract class AppHiveBoxesOpeners {
  static Map<AppHiveAdapterEnum, AppHiveBoxOpener> boxOpeners = {
    ///region Base

    AppHiveAdapterEnum.baseAdapter: (
      HiveAesCipher? encryptionCipher,
      String path,
      String prefix,
      String suffix,
    ) =>
        AppHiveUtils.openBox<BaseEntity>(
          appHiveAdapter: AppHiveAdapterEnum.baseAdapter,
          encryptionCipher: encryptionCipher,
          path: path,
          prefix: prefix,
          suffix: suffix,
        ),

    ///endregion Base

    ///region Shared

    AppHiveAdapterEnum.descriptionAdapter: (
      HiveAesCipher? encryptionCipher,
      String path,
      String prefix,
      String suffix,
    ) =>
        AppHiveUtils.openBox<DescriptionEntity>(
          appHiveAdapter: AppHiveAdapterEnum.descriptionAdapter,
          encryptionCipher: encryptionCipher,
          path: path,
          prefix: prefix,
          suffix: suffix,
        ),
    AppHiveAdapterEnum.pricingAdapter: (
      HiveAesCipher? encryptionCipher,
      String path,
      String prefix,
      String suffix,
    ) =>
        AppHiveUtils.openBox<PricingEntity>(
          appHiveAdapter: AppHiveAdapterEnum.pricingAdapter,
          encryptionCipher: encryptionCipher,
          path: path,
          prefix: prefix,
          suffix: suffix,
        ),

    ///endregion Shared

    ///region Users

    AppHiveAdapterEnum.userAdapter: (
      HiveAesCipher? encryptionCipher,
      String path,
      String prefix,
      String suffix,
    ) =>
        AppHiveUtils.openBox<UserEntity>(
          appHiveAdapter: AppHiveAdapterEnum.userAdapter,
          encryptionCipher: encryptionCipher,
          path: path,
          prefix: prefix,
          suffix: suffix,
        ),

    AppHiveAdapterEnum.usersItemAdapter: (
      HiveAesCipher? encryptionCipher,
      String path,
      String prefix,
      String suffix,
    ) =>
        AppHiveUtils.openBox<UsersItemEntity>(
          appHiveAdapter: AppHiveAdapterEnum.usersItemAdapter,
          encryptionCipher: encryptionCipher,
          path: path,
          prefix: prefix,
          suffix: suffix,
        ),

    ///endregion Users

    ///region Notifications
    AppHiveAdapterEnum.notificationAdapter: (
      HiveAesCipher? encryptionCipher,
      String path,
      String prefix,
      String suffix,
    ) =>
        AppHiveUtils.openBox<NotificationEntity>(
          appHiveAdapter: AppHiveAdapterEnum.notificationAdapter,
          encryptionCipher: encryptionCipher,
          path: path,
          prefix: prefix,
          suffix: suffix,
        ),

    ///endregion Notifications

    ///region Media
    AppHiveAdapterEnum.mediaAdapter: (
      HiveAesCipher? encryptionCipher,
      String path,
      String prefix,
      String suffix,
    ) =>
        AppHiveUtils.openBox<MediaEntity>(
          appHiveAdapter: AppHiveAdapterEnum.mediaAdapter,
          encryptionCipher: encryptionCipher,
          path: path,
          prefix: prefix,
          suffix: suffix,
        ),

    ///endregion Media
  };
}
