import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/constants/enums/favorite_types_enum.dart';

final favoritesTypesTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      FavoriteTypesEnum.category  .key: localization.categories,
      FavoriteTypesEnum.store.key: localization.stores,
      FavoriteTypesEnum.product.key: localization.products,
      FavoriteTypesEnum.productVariation.key: localization.products,
    };

    return words[key] ?? '';
  },
);
