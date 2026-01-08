import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ad.dart';

class AdContactSellerView extends ConsumerWidget {
  final Ad ad;

  const AdContactSellerView({
    super.key,
    required this.ad,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Container(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(
          AppDimensions.radius12,
        ),
        boxShadow: [
          BoxShadow(
            color: context.theme.colorScheme.onSurfaceVariant.applyOpacity(
              value: AppConstants.opacity_01,
            ),
            blurRadius: AppDimensions.radius10,
            offset: const Offset(
              AppDimensions.zero,
              AppDimensions.marginOrPadding04,
            ),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Row
          Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: AppDimensions.radius28,
                backgroundImage: (ad.user?.profilePictureUri != null)
                    ? NetworkImage(
                        ad.user!.profilePictureUri!,
                      )
                    : null,
                backgroundColor: context.theme.colorScheme.surfaceContainerHighest,
                child: (ad.user?.profilePictureUri == null)
                    ? const Icon(
                        Icons.person,
                      )
                    : null,
              ),

              const Gap(
                AppDimensions.marginOrPadding16,
              ),

              // Seller info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Username
                    AppTextWidget(
                      ad.user?.username ?? '',
                      fontSize: AppDimensions.fontSize16,
                      fontWeight: FontWeight.bold,
                    ),

                    const Gap(
                      AppDimensions.marginOrPadding04,
                    ),

                    // Ads count
                    AppTextWidget(
                      '${ad.user?.postedAdCount ?? 0} ${context.localization.classifiedAdsCount}',
                      fontSize: AppDimensions.fontSize14,
                      textColor: context.theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Gap(
            AppDimensions.marginOrPadding12,
          ),

          // Divider
          const Divider(),

          const Gap(
            AppDimensions.marginOrPadding08,
          ),

          // Footer Row
          Row(
            children: [
              // Info icon
              Icon(
                Icons.history,
                size: AppDimensions.iconSize16,
                color: context.theme.colorScheme.onSurfaceVariant,
              ),

              const Gap(
                AppDimensions.marginOrPadding08,
              ),

              // Last seen text
              AppTextWidget(
                '${context.localization.lastSeenSince} ${ad.user?.lastSeenSince(ref: ref) ?? ''}',
                fontSize: AppDimensions.fontSize12,
                textColor: context.theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
