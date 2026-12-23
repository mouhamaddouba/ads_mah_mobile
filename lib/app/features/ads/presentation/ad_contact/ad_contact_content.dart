import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
import 'providers/ad_contact_controller_provider.dart';
import 'widgets/views/ad_contact_message_view.dart';
import 'widgets/views/ad_contact_seller_view.dart';

class AdContactContent extends ConsumerWidget {
  final Ad ad;

  const AdContactContent({
    super.key,
    required this.ad,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    ref.listen(
      adContactControllerProvider(ad),
      (previous, next) {
        if (next.existingChat != null && previous?.existingChat == null) {
          context.pushReplacementNamed(
            AppRouterEnum.chatDetails.name,
            extra: {
              AppRouterKeys.chat: next.existingChat,
            },
          );
        }
      },
    );

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Spacing
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Seller Card
          AdContactSellerView(
            ad: ad,
          ),

          // Spacing
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Message Area
          AdContactMessageView(
            ad: ad,
          ),

          // Bottom Spacing
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}
