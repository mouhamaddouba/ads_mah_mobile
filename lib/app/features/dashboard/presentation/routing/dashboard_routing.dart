import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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

  void toAbout() {
    pushNamed(
      AppRouterEnum.about.name,
    );
  }

  void toLogin() {
    goNamed(
      AppRouterEnum.login.name,
    );
  }
}
