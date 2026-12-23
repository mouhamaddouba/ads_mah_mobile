import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_typing_dots_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_details_controller_provider.dart';

/// The other party's typing state, shown as a bubble of three breathing dots at the bottom
/// of the conversation. It inflates from its tail corner and deflates when they stop.
class ChatDetailsTypingIndicatorView extends ConsumerWidget {
  const ChatDetailsTypingIndicatorView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isTyping = ref.watch(
      chatDetailsControllerProvider.select(
        (value) => value.isOtherPartyTyping && !value.isBlocked,
      ),
    );
    final scheme = Theme.of(context).colorScheme;

    return AnimatedSize(
      duration: AppMotion.medium,
      curve: AppMotion.emphasized,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: AppMotion.medium,
        switchInCurve: AppMotion.softBack,
        switchOutCurve: AppMotion.emphasizedAccelerate,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: animation,
            alignment: Alignment.bottomRight,
            child: child,
          ),
        ),
        child: !isTyping
            ? const SizedBox(key: ValueKey('idle'), width: double.infinity)
            : Align(
                key: const ValueKey('typing'),
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10, right: 6),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      border: Border.all(color: scheme.onSurface.withValues(alpha: 0.08), width: 0.8),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(6),
                      ),
                    ),
                    child: ChatTypingDotsWidget(color: scheme.onSurface.withValues(alpha: 0.7)),
                  ),
                ),
              ),
      ),
    );
  }
}
