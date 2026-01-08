import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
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
    return SingleChildScrollView(
      child: Column(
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
