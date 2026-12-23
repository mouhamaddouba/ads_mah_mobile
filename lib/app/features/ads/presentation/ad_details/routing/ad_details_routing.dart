import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import '../../../domain/entities/ad.dart';

extension AdDetailsRouting on BuildContext {
  void adDetailsToAdDetails({
    required int adId,
  }) {
    pushNamed(
      AppRouterEnum.adDetails.name,
      pathParameters: {
        AppRouterKeys.adId: adId.toString(),
      },
    );
  }
}

extension AdDetailsRoutingRef on Ref {
  void adDetailsToLogin() {
    router.pushNamed(
      AppRouterEnum.login.name,
    );
  }

  void adDetailsToMyAds() {
    router.pushNamed(
      AppRouterEnum.myAds.name,
    );
  }

  void adDetailsToPublishAd({
    required Ad ad,
    PublishAdModeEnum? mode,
  }) {
    router.pushReplacementNamed(
      AppRouterEnum.publishAd.name,
      extra: {
        if (mode != null) AppRouterKeys.publishAdMode: mode,
        AppRouterKeys.ad: ad,
      },
    );
  }

  void adDetailsToChatDetails({
    required Chat chat,
  }) {
    router.pushNamed(
      AppRouterEnum.chatDetails.name,
      extra: {
        AppRouterKeys.chat: chat,
      },
    );
  }

  void adDetailsToAdContact({
    required Ad ad,
  }) {
    router.pushNamed(
      AppRouterEnum.adContact.name,
      extra: {
        AppRouterKeys.ad: ad,
      },
    );
  }
}
