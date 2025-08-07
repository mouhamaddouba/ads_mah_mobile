import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/constants/enums/reviews_type_enum.dart';

final reviewsTypeTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      ReviewsTypeEnum.order.question: localization.orderQuestion,
      ReviewsTypeEnum.store.question: localization.storeQuestion,
      ReviewsTypeEnum.product.question: localization.productQuestion,
      ReviewsTypeEnum.productVariation.question: localization.productVariationQuestion,
      ReviewsTypeEnum.delivery.question: localization.deliveryUserQuestion,
    };

    return words[key] ?? '';
  },
);
