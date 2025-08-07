import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension ProductDetailsRouting on BuildContext {
  void toPdfViewer({
    required Media media,
    required String title,
    required int? initPage,
    required bool isFromRemote,
  }) {
    pushNamed(
      AppRouterEnum.pdfViewer.name,
      extra: {
        AppRouterKeys.media: media,
        AppRouterKeys.title: title,
        AppRouterKeys.initPage: initPage,
        AppRouterKeys.isFromRemote: isFromRemote,
      },
    );
  }

  void productDetailsToStoreDetails({
    required String id,
  }) {
    pushNamed(
      AppRouterEnum.storeDetails.name,
      extra: {
        AppRouterKeys.storeId: id,
      },
    );
  }


}
