import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';

class AdBoost {
  final AdBoostTypeEnum type;

  const AdBoost({
    required this.type,
  });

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