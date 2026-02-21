import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../core/values/constants/app_assets.dart';
import '../models/ad_boost_model.dart';

final adBoostModelsProvider = Provider<List<AdBoostModel>>((ref) {
  final appAssets = AppAssets.getInstance();
  final localizations = ref.read(appLocalizationsProvider);

  return [
    AdBoostModel(
      svgPath: appAssets.boost01,
      title: localizations.adBoostPrioritizedTitle,
      description: localizations.adBoostPrioritizedDescription,
      priceText: localizations.adBoostPrioritizedPrice,
      priceValue: 30000.0,
      durationText: localizations.adBoostPrioritizedDuration,
      apiType: 'prioritized',
    ),
    AdBoostModel(
      svgPath: appAssets.boost02,
      title: localizations.adBoostSpecialTitle,
      description: localizations.adBoostSpecialDescription,
      priceText: localizations.adBoostSpecialPrice,
      priceValue: 15000.0,
      durationText: localizations.adBoostSpecialDuration,
      apiType: 'special',
      badgeText: localizations.recommended,
    ),
    AdBoostModel(
      svgPath: appAssets.boost03,
      title: localizations.adBoostUrgentTitle,
      description: localizations.adBoostUrgentDescription,
      priceText: localizations.adBoostUrgentPrice,
      priceValue: 15000.0,
      durationText: localizations.adBoostUrgentDuration,
      apiType: 'urgent',
    ),
  ];
});

final selectedAdBoostsProvider = StateProvider.autoDispose<Set<AdBoostModel>>((ref) {
  return {};
});

final adBoostsLoadingProvider = StateProvider.autoDispose<bool>((ref) {
  return false;
});
