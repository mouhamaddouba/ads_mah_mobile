import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/chat_details_controller_provider.dart';
import 'widgets/views/chat_details_ad_summary_view.dart';
import 'widgets/views/chat_details_input_view.dart';
import 'widgets/views/chat_details_messages_view.dart';
import 'widgets/views/chat_details_review_view.dart';

/// Chat details body. The conversation fills the whole screen; the ad ticket floats on top
/// and the composer floats at the bottom, so new bubbles rise from behind the composer and
/// old ones drift away under the ticket.
class ChatDetailsContent extends ConsumerStatefulWidget {
  final int chatId;

  const ChatDetailsContent({
    super.key,
    required this.chatId,
  });

  @override
  ConsumerState<ChatDetailsContent> createState() => _ChatDetailsContentState();
}

class _ChatDetailsContentState extends ConsumerState<ChatDetailsContent> {
  double _top = 92;
  double _bottom = 76;

  @override
  Widget build(
    BuildContext context,
  ) {
    final isLoading = ref.watch(chatDetailsControllerProvider.select((value) => value.isLoading));
    final showReviewSection = ref.watch(chatDetailsControllerProvider.select((value) => value.showReviewSection));
    final background = Theme.of(context).colorScheme.surface;

    if (isLoading) {
      return const Center(
        child: AppOrbitLoader(),
      );
    }

    return Stack(
      children: [
        // Conversation
        Positioned.fill(
          child: ChatDetailsMessagesView(
            topInset: _top,
            bottomInset: _bottom,
          ),
        ),

        // Ad ticket with a paper fade under it
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _SizeReporter(
            onSize: (size) {
              if ((size.height - _top).abs() > 0.5) setState(() => _top = size.height);
            },
            child: _Fade(
              color: background,
              fromTop: true,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
                child: ChatDetailsAdSummaryView(chatId: widget.chatId),
              ),
            ),
          ),
        ),

        // Composer
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: _SizeReporter(
            onSize: (size) {
              if ((size.height - _bottom).abs() > 0.5) setState(() => _bottom = size.height);
            },
            child: _Fade(
              color: background,
              fromTop: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSize(
                    duration: AppMotion.medium,
                    curve: AppMotion.emphasized,
                    child: showReviewSection ? const ChatDetailsReviewView() : const SizedBox(width: double.infinity),
                  ),
                  const ChatDetailsInputView(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Solid paper behind [child] that dissolves into the conversation on one side.
class _Fade extends StatelessWidget {
  final Color color;
  final bool fromTop;
  final Widget child;

  const _Fade({required this.color, required this.fromTop, required this.child});

  @override
  Widget build(BuildContext context) {
    const fade = 18.0;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: fromTop ? Alignment.topCenter : Alignment.bottomCenter,
          end: fromTop ? Alignment.bottomCenter : Alignment.topCenter,
          colors: [color, color, color.withValues(alpha: 0)],
          stops: const [0, 0.75, 1],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: fromTop ? fade : 0, top: fromTop ? 0 : fade),
        child: child,
      ),
    );
  }
}

/// Reports its child's size after every layout.
class _SizeReporter extends SingleChildRenderObjectWidget {
  final ValueChanged<Size> onSize;

  const _SizeReporter({required this.onSize, required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderSizeReporter(onSize);

  @override
  void updateRenderObject(BuildContext context, covariant _RenderSizeReporter renderObject) {
    renderObject.onSize = onSize;
  }
}

class _RenderSizeReporter extends RenderProxyBox {
  ValueChanged<Size> onSize;
  Size? _last;

  _RenderSizeReporter(this.onSize);

  @override
  void performLayout() {
    super.performLayout();
    if (_last != size) {
      _last = size;
      final s = size;
      WidgetsBinding.instance.addPostFrameCallback((_) => onSize(s));
    }
  }
}
