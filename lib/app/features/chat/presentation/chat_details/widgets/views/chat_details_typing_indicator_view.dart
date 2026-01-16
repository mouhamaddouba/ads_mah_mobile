import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_details_controller_provider.dart';

/// Displays typing indicator when other party is typing.
class ChatDetailsTypingIndicatorView extends ConsumerWidget {
  const ChatDetailsTypingIndicatorView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isOtherPartyTyping = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isOtherPartyTyping,
      ),
    );

    if (!isOtherPartyTyping) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding08,
      ),
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Dots
          _buildTypingDots(
            context,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding08,
          ),

          // Typing text
          AppTextWidget(
            context.localization.typing,
            textStyle: context.theme.textTheme.bodySmall?.copyWith(
              color: context.theme.colorScheme.primary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingDots(
    BuildContext context,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        3,
        (
          index,
        ) {
          return TweenAnimationBuilder<double>(
            tween: Tween(
              begin: 0,
              end: 1,
            ),
            duration: Duration(
              milliseconds: 600 + (index * 200),
            ),
            builder: (
              context,
              value,
              child,
            ) {
              return Transform.translate(
                offset: Offset(
                  AppDimensions.zero,
                  -AppDimensions.marginOrPadding04 * (1 - value),
                ),
                child: Container(
                  width: AppDimensions.marginOrPadding06,
                  height: AppDimensions.marginOrPadding06,
                  margin: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding02,
                  ),
                  decoration: BoxDecoration(
                    color: context.theme.colorScheme.primary.applyOpacity(
                      value: value,
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
