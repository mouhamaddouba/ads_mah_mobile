import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_user_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/routing/dashboard_routing.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/routing/profile_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/app_settings_controller_provider.dart';
import 'values/account_texts.dart';
import 'widgets/app_settings_group_widget.dart';
import 'widgets/app_settings_row_widget.dart';
import 'widgets/views/app_settings_about_group_view.dart';
import 'widgets/views/app_settings_account_group_view.dart';
import 'widgets/views/app_settings_guest_invite_view.dart';
import 'widgets/views/app_settings_header_view.dart';
import 'widgets/views/app_settings_marketplace_group_view.dart';
import 'widgets/views/app_settings_preferences_group_view.dart';
import 'widgets/views/app_settings_profile_card_view.dart';
import 'widgets/views/app_settings_profile_strength_view.dart';

/// The account tab: who is signed in (or an invitation to sign in), their corner of the
/// marketplace, account, preferences and about, each block settling in after the one above.
class AppSettingsContent extends ConsumerWidget {
  const AppSettingsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final texts = AccountTexts.of(context);
    // Only read the user when signed in: reading it as a guest asks the API for a user
    final isGuestState = ref.watch(appSettingsControllerProvider.select((value) => value.isGuest)) || ref.watch(authServiceProvider).isGuest;
    final user = isGuestState ? null : ref.watch(authUserProvider).valueOrNull;
    final isGuest = isGuestState || user == null;

    final blocks = <Widget>[
      AppSettingsHeaderView(
        subtitle: isGuest ? texts.accountGuestSubtitle : null,
        onNotificationsTap: isGuest ? null : () => context.toNotifications(),
      ),
      if (isGuest)
        AppSettingsGuestInviteView(
          onSignIn: () => context.pushNamed(AppRouterEnum.login.name),
          onCreateAccount: () => context.pushNamed(AppRouterEnum.register.name),
        )
      else ...[
        AppSettingsProfileCardView(
          user: user,
          onTap: () => context.toProfile(),
        ),
        AppSettingsProfileStrengthView(
          user: user,
          onEditProfile: () => context.profileToSettings(),
          onSecurity: () => context.profileToSecurity(),
        ),
        AppSettingsMarketplaceGroupView(storedUnreadCount: user.unreadMessagesCount),
        AppSettingsAccountGroupView(isTwoFactorEnabled: user.isTwoFactorAuthEnabled),
      ],
      const AppSettingsPreferencesGroupView(),
      const AppSettingsAboutGroupView(),
      if (!isGuest) _LogoutGroup(user: user),
      _Footer(),
    ];

    return ListView.separated(
      key: ValueKey('account-$isGuest'),
      padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 14, 20, 120),
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      itemCount: blocks.length,
      separatorBuilder: (context, index) => SizedBox(height: index == 0 ? 18 : 22),
      itemBuilder: (context, index) => AppSettleIn(
        index: index,
        offsetY: 22,
        child: blocks[index],
      ),
    );
  }
}

class _LogoutGroup extends ConsumerWidget {
  final AuthUserData user;

  const _LogoutGroup({required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AccountTexts.of(context);

    return AppSettingsGroupWidget(
      children: [
        AppSettingsRowWidget(
          icon: Icons.logout_rounded,
          title: texts.logout,
          subtitle: user.email,
          destructive: true,
          showChevron: false,
          onTap: () => context.showAlertDialog<void>(
            message: texts.logoutConfirm,
            dialogTypeEnum: DialogTypeEnum.neutral,
            onOk: () {
              context.pop();
              final controller = ref.read(appSettingsControllerProvider.notifier);
              controller.logout(
                onSuccess: () {
                  ref.invalidate(authUserProvider);
                  ref.read(dashboardControllerProvider.notifier).toFirsPage();
                  controller.prepareInitialData();
                },
                onFailure: (message) => context.showAlertDialog<void>(
                  message: message,
                  dialogTypeEnum: DialogTypeEnum.error,
                ),
              );
            },
            onCancel: () => context.pop(),
          ),
        ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AccountTexts.of(context);
    return Column(
      children: [
        Icon(Icons.storefront_rounded, size: 22, color: scheme.onSurface.withValues(alpha: 0.2)),
        const SizedBox(height: 6),
        Text(
          '${context.localization.tarbooshPlatformForClassifiedAds}  ·  ${texts.madeWithCare}',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, height: 1.4, color: scheme.onSurface.withValues(alpha: 0.35)),
        ),
      ],
    );
  }
}
