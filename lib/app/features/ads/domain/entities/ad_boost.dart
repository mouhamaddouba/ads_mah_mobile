import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';

class AdBoost {
  final AdBoostTypeEnum type;

  const AdBoost({
    required this.type,
  });

  /// Returns null for boost types this app version does not know.
  static AdBoost? tryFromJson(
    Map<String, dynamic> json,
  ) {
    final type = AppJsonUtils.enumByKey(
      AdBoostTypeEnum.values,
      (AdBoostTypeEnum boostType) => boostType.key,
      json['type'],
    );
    return type == null ? null : AdBoost(type: type);
  }

  factory AdBoost.fromJson(
    Map<String, dynamic> json,
  ) {
    return AdBoost(
      type: AdBoostTypeEnum.values.firstWhere(
        (
          AdBoostTypeEnum boostType,
        ) =>
            boostType.key == json['type'] as String,
      ),
    );
  }
}