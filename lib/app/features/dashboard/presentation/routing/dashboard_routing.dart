import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/features/settings/core/values/enums/settings_about_app_section_enum.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension DashboardRouting on BuildContext {
  void toProfile() {
    pushNamed(
      AppRouterEnum.profile.name,
    );
  }

  void toReports() {}

  void toNotifications() {
    pushNamed(
      AppRouterEnum.notifications.name,
    );
  }

  void toSettings() {}

  void toKnowledgeBases() {
    pushNamed(
      AppRouterEnum.knowledgeBases.name,
    );
  }

  void toContactUs() {
    pushNamed(
      AppRouterEnum.contactUs.name,
    );
  }

  void toShare() {}

  void toAbout({
    required SettingsAboutAppSectionEnum type,
  }) {
    pushNamed(
      AppRouterEnum.about.name,
      extra: {
        AppRouterKeys.aboutSettingType: type,
      },
    );
  }

  void toLogin() {
    pushNamed(
      AppRouterEnum.login.name,
    );
  }
}

extension DashboardRoutingRef on Ref {
  void dashboardToLogin() {
    router.pushNamed(
      AppRouterEnum.login.name,
    );
  }

  void dashboardToPublishAd() {
    router.pushNamed(
      AppRouterEnum.publishAd.name,
    );
  }

  void dashboardToMessages() {
    router.pushNamed(
      AppRouterEnum.chat.name,
    );
  }

  void dashboardToFavoriteAds() {
    router.pushNamed(
      AppRouterEnum.favoriteAds.name,
    );
  }

  void dashboardToNotifications() {
    router.pushNamed(
      AppRouterEnum.notifications.name,
    );
  }

  void dashboardToAppSettings() {
    router.pushNamed(
      AppRouterEnum.appSettings.name,
    );
  }

  void dashboardToProfile() {
    router.pushNamed(
      AppRouterEnum.profile.name,
    );
  }

  void dashboardToAdsSearch({
    int? categoryId,
    int? selectableCategorySpecId,
    int? selectableCategorySpecSelectedValueId,
    String? initialSearchText,
  }) {
    router.pushNamed(
      AppRouterEnum.adsSearch.name,
      extra: {
        AppRouterKeys.categoryId: categoryId,
        AppRouterKeys.selectableCategorySpecId: selectableCategorySpecId,
        AppRouterKeys.selectableCategorySpecSelectedValueId: selectableCategorySpecSelectedValueId,
        AppRouterKeys.initialSearchText: initialSearchText,
      },
    );
  }
}
