import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

/// Empty state view when there are no chats.
class ChatEmptyView extends StatelessWidget {
  const ChatEmptyView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(
          AppDimensions.marginOrPadding24,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Icon(
              Icons.chat_bubble_outline,
              size: AppDimensions.iconSize64,
              color: context.theme.colorScheme.onSurface.applyOpacity(
                value: AppConstants.opacity_03,
              ),
            ),

            const Gap(
              AppDimensions.marginOrPadding16,
            ),

            // Text
            Text(
              context.localization.noMessages,
              style: context.theme.textTheme.titleMedium?.copyWith(
                color: context.theme.colorScheme.onSurface.applyOpacity(
                  value: AppConstants.opacity_05,
                ),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
