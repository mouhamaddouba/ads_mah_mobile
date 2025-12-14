import 'package:ads_mah_mobile/app/global_widgets/app_tab_bar_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/my_ads/my_ads_tab_view_tab_bar_item_enum.dart';

final myAdsTabViewTabBarItemsProvider = Provider.autoDispose<Map<String, AppTabBarItem>>(
  (
    Ref ref,
  ) {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    return {
      // Active ads
      MyAdsTabViewTabBarItemEnum.item01.key: AppTabBarItem(
        text: localizations.activeAds,
      ),

      // Expired ads
      MyAdsTabViewTabBarItemEnum.item02.key: AppTabBarItem(
        text: localizations.expiredAds,
      ),
    };
  },
);