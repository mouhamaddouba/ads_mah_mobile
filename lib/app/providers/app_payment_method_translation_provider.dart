import 'package:ads_mah_mobile/app/core/error/enums/app_failures_enum.dart';
import 'package:ads_mah_mobile/app/core/network/enums/app_status_code_enums.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_payment_method_enum.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/app_strings.dart';
import '../core/values/constants/enums/order/order_by_enum.dart';

final appPaymentMethodTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      AppPaymentMethodEnum.cash.key: localization.cash,
      AppPaymentMethodEnum.bankTransfer.key: localization.bankTransfer,
      AppPaymentMethodEnum.bankDevicePOS.key: localization.bankDevicePOS,
    };

    return words[key] ?? '';
  },
);
