import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/providers/chat_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/core/enum/dashboard_page_enum.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/routing/profile_routing.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../values/account_texts.dart';
import '../app_settings_group_widget.dart';
import '../app_settings_row_widget.dart';

/// The user's corner of the marketplace: their ads, what they saved, their chats, and a quick
/// way to publish.
class AppSettingsMarketplaceGroupView extends ConsumerWidget {
  final int storedUnreadCount;

  const AppSettingsMarketplaceGroupView({
    super.key,
    this.storedUnreadCount = 0,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final texts = AccountTexts.of(context);
    final liveUnread = ref.watch(chatControllerProvider.select((value) => value.totalUnreadCount));
    final unread = liveUnread > 0 ? liveUnread : storedUnreadCount;
    final dashboard = ref.read(dashboardControllerProvider.notifier);

    return AppSettingsGroupWidget(
      title: texts.marketplace,
      children: [
        AppSettingsRowWidget(
          key: const ValueKey('account-row-my-ads'),
          icon: Icons.sell_outlined,
          tint: const Color(0xFF1F6E54),
          title: context.localization.myAds,
          subtitle: texts.myAdsSubtitle,
          onTap: () => context.profileToMyAds(),
        ),
        AppSettingsRowWidget(
          icon: Icons.favorite_border_rounded,
          tint: const Color(0xFFD2553F),
          title: context.localization.favorites,
          subtitle: texts.favoritesSubtitle,
          onTap: () => dashboard.updateSelectedPageKey(value: DashboardPageEnum.favoriteAds.key),
        ),
        AppSettingsRowWidget(
          icon: Icons.chat_bubble_outline_rounded,
          tint: const Color(0xFF3F7FB5),
          title: context.localization.messages,
          subtitle: unread > 0 ? texts.unreadCount(unread) : texts.messagesSubtitle,
          badge: unread,
          onTap: dashboard.toMessages,
        ),
        AppSettingsRowWidget(
          icon: Icons.add_circle_outline_rounded,
          tint: const Color(0xFFE8902E),
          title: context.localization.publishAnAd,
          subtitle: texts.publishSubtitle,
          onTap: dashboard.toPublishAd,
        ),
      ],
    );
  }
}
