import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_details_controller_provider.dart';

/// Widget showing a summary of the ad associated with the chat.
class ChatDetailsAdSummaryView extends ConsumerWidget {
  final int chatId;

  const ChatDetailsAdSummaryView({
    super.key,
    required this.chatId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final chat = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.chat,
      ),
    );

    if (chat == null) {
      return const SizedBox.shrink();
    }

    final adImageUrl = chat.adImageUrl != null ? '${AppUrls.serverUrl}/storage/${chat.adImageUrl}' : null;

    return Column(
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding12,
        ),

        // Divider
        AppDividerWidget(),

        // Space
        Gap(
          AppDimensions.marginOrPadding12,
        ),

        // Info
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding16,
          ),
          child: AppRippleWidget(
            onTap: () {
              context.pushNamed(
                AppRouterEnum.adDetails.name,
                pathParameters: {
                  AppRouterKeys.adId: chat.adId.toString(),
                },
              );
            },
            child: Row(
              children: [
                // Ad thumbnail
                Stack(
                  children: [
                    // Image
                    ClipRRect(
                      borderRadius: const BorderRadiusDirectional.only(
                        topStart: Radius.circular(
                          AppDimensions.radius16,
                        ),
                        topEnd: Radius.circular(
                          AppDimensions.radius16,
                        ),
                        bottomEnd: Radius.circular(
                          AppDimensions.radius16,
                        ),
                        bottomStart: Radius.zero,
                      ),
                      child: AppImageWidget(
                        path: adImageUrl,
                        width: AppDimensions.width50,
                        height: AppDimensions.height50,
                        radius: AppDimensions.zero,
                        fit: BoxFit.cover,
                        isRounded: false,
                        disablePreview: true,
                        isPadding: false,
                      ),
                    ),

                    // Overlay
                    ClipRRect(
                      borderRadius: const BorderRadiusDirectional.only(
                        topStart: Radius.circular(
                          AppDimensions.radius16,
                        ),
                        topEnd: Radius.circular(
                          AppDimensions.radius16,
                        ),
                        bottomEnd: Radius.circular(
                          AppDimensions.radius16,
                        ),
                        bottomStart: Radius.zero,
                      ),
                      child: Container(
                        width: AppDimensions.width50,
                        height: AppDimensions.height50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.applyOpacity(
                                value: AppConstants.opacity_06,
                              ),
                              Colors.transparent,
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const Gap(
                  AppDimensions.marginOrPadding12,
                ),

                // Ad title and price
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTextWidget(
                        chat.adTitle,
                        fontWeight: FontWeight.bold,
                        fontSize: AppDimensions.fontSize16,
                        maxLines: 1,
                        textAlign: TextAlign.start,
                      ),
                      const Gap(
                        AppDimensions.marginOrPadding04,
                      ),
                      AppTextWidget(
                        '${chat.adPrice} ${context.localization.sp}',
                        fontWeight: FontWeight.w500,
                        fontSize: AppDimensions.fontSize14,
                        textColor: context.theme.colorScheme.onSurfaceVariant,
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding12,
        ),
      ],
    );
  }
}
