import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/domain/drawer_item.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

final dashboardDrawerItemsListProvider =
    FutureProvider.autoDispose.family<List<DrawerItem>, BuildContext>(
  (ref, context) async {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final generalSetting = settingsService.general;

    final localeName = ref.read(
      localeNameProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = false;

    return [
      // Publish ad
      DrawerItem(
        iconData: Icons.add_box_outlined,
        title: localizations.publishAnAd,
        onTap: () async {
          ref.router.pushNamed(
            AppRouterEnum.publishAd.name,
          );
        },
      ),

      // Search ads
      DrawerItem(
        iconData: Icons.search,
        title: localizations.search,
        onTap: () async {
          ref.router.pushNamed(
            AppRouterEnum.adsSearch.name,
          );
        },
      ),

      // Messages
      DrawerItem(
        iconData: Icons.message_outlined,
        title: localizations.messages,
        onTap: () async {
          ref.router.pushNamed(
            AppRouterEnum.favoriteAds.name,
          );
        },
      ),

      // Favorite ads
      DrawerItem(
        iconData: Icons.favorite_outline,
        title: localizations.favorites,
        onTap: () async {
          ref.router.pushNamed(
            AppRouterEnum.favoriteAds.name,
          );
        },
      ),

      // Profile
      if (!isGuest)
        DrawerItem(
          iconData: MdiIcons.accountOutline,
          title: localizations.profile,
          onTap: () => ref.router.pushNamed(
            AppRouterEnum.profile.name,
          ),
        ),

      // Home
      // DrawerItem(
      //   iconData: Icons.home_outlined,
      //   title: localizations.home,
      //   onTap: () {
      //     ref.router.goNamed(
      //       AppRouterEnum.dashboard.name,
      //     );
      //
      //     final congtroller = ref.read(
      //       dashboardControllerProvider.notifier,
      //     );
      //     congtroller.updateSelectedPageIndex(
      //       index: 0,
      //     );
      //   },
      // ),

      // Products
      // DrawerItem(
      //   iconData: Icons.propane_tank_outlined,
      //   title: localizations.products,
      //   onTap: () {
      //     ref.router.pushNamed(
      //       AppRouterEnum.products.name,
      //     );
      //   },
      // ),

      // Stores
      // DrawerItem(
      //   iconData: Icons.account_balance_outlined,
      //   title: localizations.stores,
      //   onTap: () {
      //     ref.router.pushNamed(
      //       AppRouterEnum.stores.name,
      //     );
      //   },
      // ),

      // Orders
      // DrawerItem(
      //   iconData: Icons.delivery_dining_outlined,
      //   title: localizations.orders,
      //   onTap: () {
      //     ref.router.goNamed(
      //       AppRouterEnum.dashboard.name,
      //     );
      //
      //     ref
      //         .read(
      //           dashboardControllerProvider.notifier,
      //         )
      //         .updateSelectedPageIndex(
      //           index: 1,
      //         );
      //   },
      // ),

      // Notifications
      // DrawerItem(
      //   iconData: Icons.notifications_none_rounded,
      //   title: localizations.notifications,
      //   onTap: () => ref.router.pushNamed(
      //     AppRouterEnum.notifications.name,
      //   ),
      // ),

      // Settings
      // DrawerItem(
      //   iconData: Icons.settings_outlined,
      //   title: localizations.settings,
      //   onTap: () {
      //     ref.router.goNamed(
      //       AppRouterEnum.dashboard.name,
      //     );
      //
      //     ref
      //         .read(
      //           dashboardControllerProvider.notifier,
      //         )
      //         .updateSelectedPageIndex(
      //           index: 2,
      //         );
      //   },
      // ),

      // Knowledge bases
      // DrawerItem(
      //   iconData: Icons.question_mark_rounded,
      //   title: localizations.knowledgeBases,
      //   onTap: () {
      //     ref.router.pushNamed(
      //       AppRouterEnum.knowledgeBases.name,
      //     );
      //   },
      // ),

      // Contact us
      // DrawerItem(
      //   iconData: Icons.contact_support_outlined,
      //   title: localizations.contactUs,
      //   onTap: () async {
      //     final result = await context.showAppModalBottomSheet(
      //       isScrollControlled: false,
      //       widget: const ContactUsSheetView(),
      //     );
      //   },
      // ),

      // Share
      // DrawerItem(
      //   iconData: Icons.share_outlined,
      //   title: localizations.share,
      //   onTap: () async {
      //     final result = await context.showAppModalBottomSheet(
      //       isScrollControlled: false,
      //       widget: const ShareSheetView(),
      //     );
      //   },
      // ),

      // Privacy Policy
      // DrawerItem(
      //   iconData: Icons.privacy_tip_outlined,
      //   title: localizations.privacyPolicy,
      //   onTap: () async {
      //     await AppLauncherUtils.launchInBrowser(
      //       generalSetting.privacyPolicy[localeName] ?? '',
      //     );
      //   },
      // ),

      // Terms and Conditions
      // DrawerItem(
      //   iconData: Icons.description_outlined,
      //   title: localizations.termsAndConditions,
      //   onTap: () async {
      //     await AppLauncherUtils.launchInBrowser(
      //       generalSetting.termsAndConditions[localeName] ?? '',
      //     );
      //   },
      // ),

      // About
      // DrawerItem(
      //   iconData: Icons.info_outline_rounded,
      //   title: localizations.about,
      //   onTap: () => ref.router.pushNamed(
      //     AppRouterEnum.about.name,
      //   ),
      // ),

      // Logout
      // if (!isGuest)
      //   DrawerItem(
      //     iconData: MdiIcons.logout,
      //     title: localizations.logout,
      //     onTap: () async {
      //       await context.showAlertDialog(
      //         message: context.localization.areYouSureToLogoutAllYourDataWillBeDeleted,
      //         dialogTypeEnum: DialogTypeEnum.warning,
      //         onOk: () async {
      //           ref.router.pop();
      //
      //           ref.showLoading();
      //
      //           final authService = ref.read(
      //             authServiceProvider,
      //           );
      //
      //           await authService.logout(
      //             onSuccess: () {
      //               ref.router.goNamed(
      //                 AppRouterEnum.login.name,
      //               );
      //             },
      //             onFailure: (
      //               String message,
      //             ) async {
      //               await context.showAlertDialog(
      //                 message: message,
      //                 dialogTypeEnum: DialogTypeEnum.error,
      //               );
      //             },
      //           );
      //
      //           ref.hideLoading();
      //         },
      //         onCancel: () {
      //           ref.router.pop();
      //         },
      //       );
      //     },
      //   ),
    ];
  },
);