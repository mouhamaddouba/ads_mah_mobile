import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../constants/chat_constants.dart';
import '../../providers/chat_details_controller_provider.dart';

/// Displays typing indicator when other party is typing.
class ChatDetailsTypingIndicatorView extends HookConsumerWidget {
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

    final controller = useAnimationController(
      duration: const Duration(
        milliseconds: ChatConstants.typingIndicatorAnimationDurationMilliseconds,
      ),
    )..repeat(
        reverse: true,
      );

    return Container(
      padding: EdgeInsetsDirectional.only(
        start: AppDimensions.marginOrPadding32,
        top: AppDimensions.marginOrPadding08,
        end: AppDimensions.marginOrPadding32,
        bottom: AppDimensions.marginOrPadding16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dots
          _buildTypingDots(
            context,
            controller,
          ),
        ],
      ),
    );
  }

  Widget _buildTypingDots(
    BuildContext context,
    AnimationController controller,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (
          index,
        ) {
          final animation = CurvedAnimation(
            parent: controller,
            curve: Interval(
              index * 0.1,
              0.5 + (index * 0.1),
              curve: Curves.easeInOut,
            ),
          );

          return AnimatedBuilder(
            animation: animation,
            builder: (
              context,
              child,
            ) {
              return Transform.translate(
                offset: Offset(
                  AppDimensions.zero,
                  -AppDimensions.marginOrPadding06 * animation.value,
                ),
                child: Container(
                  width: AppDimensions.marginOrPadding06,
                  height: AppDimensions.marginOrPadding06,
                  margin: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding02,
                  ),
                  decoration: BoxDecoration(
                    color: context.theme.colorScheme.primary.applyOpacity(
                      value: 0.3 + (0.7 * animation.value),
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
