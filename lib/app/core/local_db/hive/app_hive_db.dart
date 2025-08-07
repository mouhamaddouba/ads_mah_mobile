import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_extenstions.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/local/media_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/base_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/description_entity.dart';
import 'package:ads_mah_mobile/app/features/shared/data/models/local/pricing_entity.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/local/user_entity.dart';
import 'package:ads_mah_mobile/app/features/users/data/models/local/users_item_entity.dart';
import 'package:hive/hive.dart';

import 'app_hive_adapter_enum.dart';

class AppHiveDb {
  static AppHiveDb? _instance;

  AppHiveDb._();

  static AppHiveDb getInstance() {
    _instance ??= AppHiveDb._();

    return _instance!;
  }

  Future<void> initHiveDb({
    required List<AppHiveAdapterEnum> appHiveAdapters,
    required int? userId,
    required bool withRegisterAdapters,
  }) async {
    await Hive.initHiveInAppDirectory(
      userId: userId,
    );

    if (withRegisterAdapters) {
      _registerAdapters();
    }
  }

  void _registerAdapters() {
    ///region BaseEntity

    Hive.registerAdapter<BaseEntity>(
      BaseEntityAdapter(),
    );

    ///endregion BaseEntity

    ///region Medias

    Hive.registerAdapter<MediaEntity>(
      MediaEntityAdapter(),
    );

    ///endregion Medias

    ///region Shared

    Hive.registerAdapter<DescriptionEntity>(
      DescriptionEntityAdapter(),
    );

    Hive.registerAdapter<PricingEntity>(
      PricingEntityAdapter(),
    );

    ///endregion Shared

    ///region Users

    Hive.registerAdapter<UserEntity>(
      UserEntityAdapter(),
    );

    Hive.registerAdapter<UsersItemEntity>(
      UsersItemEntityAdapter(),
    );

    ///endregion Users
  }
}
