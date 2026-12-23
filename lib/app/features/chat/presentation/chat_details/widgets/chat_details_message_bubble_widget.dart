import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_read_ticks_widget.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_texts.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../auth/providers/auth_service_provider.dart';
import '../providers/chat_details_controller_provider.dart';

/// How a bubble arrives on screen.
enum ChatBubbleEntrance {
  /// Already there when the conversation opened.
  none,

  /// Just sent: it rises out of the composer and the conversation makes room for it.
  fromComposer,

  /// Just received: it swells in from the other party's side.
  fromPeer,
}

/// One message bubble. Bubbles of the same sender stack into a group: joined corners are
/// tighter and only the newest bubble of a group has a tail and the time/ticks under it.
class ChatDetailsMessageBubbleWidget extends ConsumerStatefulWidget {
  final ChatMessage message;
  final bool isMe;
  final bool isFirstInGroup;
  final bool isLastInGroup;
  final ChatBubbleEntrance entrance;

  const ChatDetailsMessageBubbleWidget({
    super.key,
    required this.message,
    required this.isMe,
    this.isFirstInGroup = true,
    this.isLastInGroup = true,
    this.entrance = ChatBubbleEntrance.none,
  });

  @override
  ConsumerState<ChatDetailsMessageBubbleWidget> createState() => _ChatDetailsMessageBubbleWidgetState();
}

class _ChatDetailsMessageBubbleWidgetState extends ConsumerState<ChatDetailsMessageBubbleWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: widget.entrance == ChatBubbleEntrance.fromComposer ? const Duration(milliseconds: 620) : AppMotion.slow,
    value: widget.entrance == ChatBubbleEntrance.none ? 1 : 0,
  );

  @override
  void initState() {
    super.initState();
    if (widget.entrance != ChatBubbleEntrance.none) _entrance.forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bubble = _buildBubbleColumn(context);
    if (widget.entrance == ChatBubbleEntrance.none) return bubble;

    final fromComposer = widget.entrance == ChatBubbleEntrance.fromComposer;
    // Mine sit on the left, theirs on the right (kept from the original layout)
    final anchor = widget.isMe ? Alignment.bottomLeft : Alignment.bottomRight;

    return AnimatedBuilder(
      animation: _entrance,
      child: bubble,
      builder: (context, child) {
        final v = _entrance.value;
        // The slot grows first so the conversation glides up to make room
        final grow = AppMotion.emphasized.transform((v / 0.75).clamp(0.0, 1.0));
        // The bubble itself travels with a soft landing
        final travel = (fromComposer ? AppMotion.softBack : AppMotion.emphasizedDecelerate).transform(v);
        final fade = Curves.easeOut.transform((v / 0.35).clamp(0.0, 1.0));
        final rise = fromComposer ? 56.0 : 14.0;
        final scale = fromComposer ? 0.62 + 0.38 * travel : 0.86 + 0.14 * travel;
        return Align(
          alignment: Alignment.topCenter,
          heightFactor: grow,
          child: Opacity(
            opacity: fade,
            child: Transform.translate(
              offset: Offset(fromComposer ? (widget.isMe ? 18 : -18) * (1 - travel) : 0, rise * (1 - travel)),
              child: Transform.scale(
                scale: scale,
                alignment: anchor,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBubbleColumn(BuildContext context) {
    final message = widget.message;
    final isError = message.status == MessageStatus.error;
    final showMeta = widget.isLastInGroup || isError;
    // Meta hugs the tail side: physical left for mine, right for theirs, whatever the text direction
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final towardsLeft = rtl ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final towardsRight = rtl ? CrossAxisAlignment.start : CrossAxisAlignment.end;

    return Align(
      alignment: widget.isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Padding(
        padding: EdgeInsets.only(
          top: widget.isFirstInGroup ? 10 : 2,
          left: widget.isMe ? 0 : 56,
          right: widget.isMe ? 56 : 0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: widget.isMe ? towardsLeft : towardsRight,
          children: [
            _buildBubble(context),
            AnimatedSize(
              duration: AppMotion.medium,
              curve: AppMotion.emphasized,
              alignment: Alignment.topCenter,
              child: showMeta ? _buildMeta(context) : const SizedBox(width: 40),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBubble(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final isMe = widget.isMe;
    final message = widget.message;
    final fill = isMe ? scheme.primary : scheme.surface;
    final ink = isMe ? scheme.onPrimary : scheme.onSurface;

    if (message.type == ChatMessageType.image) {
      return Padding(
        padding: EdgeInsets.only(left: isMe ? _tail : 0, right: isMe ? 0 : _tail),
        child: _buildImage(context),
      );
    }

    return CustomPaint(
      painter: _BubblePainter(
        color: fill,
        border: isMe ? null : scheme.onSurface.withValues(alpha: 0.08),
        tailOnLeft: isMe,
        withTail: widget.isLastInGroup,
        topJoined: !widget.isFirstInGroup,
        bottomJoined: !widget.isLastInGroup,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: (isMe ? _tail : 0) + 14,
          right: (isMe ? 0 : _tail) + 14,
          top: 9,
          bottom: 10,
        ),
        child: Text(
          message.content,
          style: TextStyle(fontSize: 15, height: 1.45, fontWeight: FontWeight.w500, color: ink),
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    final message = widget.message;
    final imageUrl = message.imageUrl;
    final path = message.id < 0 ? imageUrl ?? '' : imageUrl?.toChatImageUrl(messageId: message.id) ?? '';

    return FutureBuilder<String?>(
      future: ref.read(authServiceProvider).token,
      builder: (context, snapshot) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: AppImageWidget(
            path: path,
            pathsToPreview: [path],
            width: 220,
            height: 165,
            fit: BoxFit.cover,
            radius: 0,
            isPadding: false,
            headers: {
              'Authorization': 'Bearer ${snapshot.data}',
            },
            disablePreview: false,
          ),
        );
      },
    );
  }

  Widget _buildMeta(BuildContext context) {
    final scheme = context.theme.colorScheme;
    final message = widget.message;
    final localeKey = ref.watch(localeNameProvider);
    final muted = scheme.onSurface.withValues(alpha: 0.42);

    if (message.status == MessageStatus.error) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          ref.read(chatDetailsControllerProvider.notifier).retryMessage(
                message: message,
                onFailure: (msg, type) async {
                  context.showToast(msg);
                },
              );
        },
        child: Padding(
          padding: const EdgeInsets.only(top: 5, left: _tail + 4, right: _tail + 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.refresh_rounded, size: 14, color: scheme.error),
              const SizedBox(width: 4),
              Text(ChatTexts.of(context).tapToRetry, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: scheme.error)),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 4, left: _tail + 6, right: _tail + 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            DateFormat('h:mm a', localeKey).format(message.createdAt),
            style: TextStyle(fontSize: 11, color: muted),
          ),
          if (widget.isMe) ...[
            const SizedBox(width: 5),
            ChatReadTicksWidget(
              status: message.status,
              color: muted,
              readColor: scheme.primary,
              size: 14,
            ),
          ],
        ],
      ),
    );
  }
}

const double _tail = 6;

/// Paints a bubble body with soft corners, tighter corners where it joins its neighbours,
/// and an optional curled tail at the bottom on the sender's side.
class _BubblePainter extends CustomPainter {
  final Color color;
  final Color? border;
  final bool tailOnLeft;
  final bool withTail;
  final bool topJoined;
  final bool bottomJoined;

  _BubblePainter({
    required this.color,
    required this.border,
    required this.tailOnLeft,
    required this.withTail,
    required this.topJoined,
    required this.bottomJoined,
  });

  Path _path(Size size) {
    const big = 20.0;
    const small = 6.0;
    final h = size.height;
    final w = size.width;
    const l = _tail;
    final r = (h / 2).clamp(0.0, big);
    final tl = topJoined ? small : r;
    final bl = bottomJoined ? small : r;

    final path = Path()..moveTo(l + tl, 0);
    path.lineTo(w - r, 0);
    path.arcToPoint(Offset(w, r), radius: Radius.circular(r));
    path.lineTo(w, h - r);
    path.arcToPoint(Offset(w - r, h), radius: Radius.circular(r));
    if (withTail) {
      // A small curl: the bottom edge sweeps out to a soft tip, then tucks back into the side
      path.lineTo(l + 14, h);
      path.cubicTo(l + 6, h, l - 2, h + 0.5, 0.5, h - 0.5);
      path.cubicTo(l - 1.5, h - 2.5, l, h - 6, l, (h - 13).clamp(tl, h));
    } else {
      path.lineTo(l + bl, h);
      path.arcToPoint(Offset(l, h - bl), radius: Radius.circular(bl));
    }
    path.lineTo(l, tl);
    path.arcToPoint(Offset(l + tl, 0), radius: Radius.circular(tl));
    path.close();
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    if (!tailOnLeft) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    final path = _path(size);
    canvas.drawPath(path, Paint()..color = color);
    if (border != null) {
      canvas.drawPath(
        path,
        Paint()
          ..color = border!
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BubblePainter old) =>
      old.color != color ||
      old.border != border ||
      old.tailOnLeft != tailOnLeft ||
      old.withTail != withTail ||
      old.topJoined != topJoined ||
      old.bottomJoined != bottomJoined;
}
