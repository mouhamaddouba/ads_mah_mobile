import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../core/env/env_ui_configs.dart';
import '../../features/@application/reviews/presentation/review_sheet/review_sheet_view.dart';

class AppAddReviewWidget extends StatelessWidget {
  final String type;
  final String orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final String? name;
  final Media? image;
  final Function(
    String message,
  ) onSuccess;

  const AppAddReviewWidget({
    super.key,
    required this.type,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.name,
    required this.image,
    required this.onSuccess,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    if (!EnvUiConfigs.areFavoritesShown) {
      return SizedBox.shrink();
    }

    return AppIconWidget(
      iconData: MdiIcons.thumbUpOutline,
      color: context.theme.colorScheme.primary,
      size: AppDimensions.iconSize20,
      onTap: () async {
        final result = await context.showAppModalBottomSheet(
          widget: ReviewSheetView(
            type: type,
            orderId: orderId,
            storeId: storeId,
            productId: productId,
            productVariationId: productVariationId,
            deliveryUserId: deliveryUserId,
            name: name,
            image: image,
            onSuccess: onSuccess,
          ),
        );
      },
    );
  }
}
