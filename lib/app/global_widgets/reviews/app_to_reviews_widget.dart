import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:go_router/go_router.dart';
import '../../core/env/env_ui_configs.dart';
import '../../features/shared/domain/entities/info/review_info.dart';
import '../app_stars_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppToReviewsWidget extends StatelessWidget {
  final ReviewInfo reviewInfo;
  final String title;
  final String type;
  final String? orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final bool onlyMine;
  final int itemCount;
  final bool withAverageRating;
  final bool withRatingCount;
  final bool withToReviews;
  final Color? textColor;
  final Function() onBack;

  const AppToReviewsWidget({
    super.key,
    required this.reviewInfo,
    required this.title,
    required this.type,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.onlyMine,
    required this.itemCount,
    required this.withAverageRating,
    required this.withRatingCount,
    this.withToReviews = true,
    this.textColor,
    required this.onBack,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    if (!EnvUiConfigs.areFavoritesShown) {
      return SizedBox.shrink();
    }

    return AppRippleWidget(
      onTap: !withToReviews
          ? null
          : () async {
              await toReviews(
                context: context,
                title: title,
                type: type,
                orderId: orderId,
                storeId: storeId,
                productId: productId,
                productVariationId: productVariationId,
                deliveryUserId: deliveryUserId,
                onlyMine: onlyMine,
              );

              onBack.call();
            },
      child: AppStarsWidget(
        reviewInfo: reviewInfo,
        itemCount: itemCount,
        isEnabled: false,
        withAverageRating: withAverageRating,
        withRatingCount: withRatingCount,
        textColor: textColor,
        onChanged: (
          double value,
        ) {},
      ),
    );
  }

  Future<dynamic> toReviews({
    required BuildContext context,
    required String title,
    required String type,
    required String? orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required bool onlyMine,
  }) async {
    return context.pushNamed(
      AppRouterEnum.reviews.name,
      extra: {
        AppRouterKeys.title: title,
        AppRouterKeys.type: type,
        AppRouterKeys.orderId: orderId,
        AppRouterKeys.storeId: storeId,
        AppRouterKeys.productId: productId,
        AppRouterKeys.productVariationId: productVariationId,
        AppRouterKeys.deliveryUserId: deliveryUserId,
        AppRouterKeys.onlyMine: onlyMine,
      },
    );
  }
}