import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

/// Widget for a single message bubble.
class ChatDetailsMessageBubbleWidget extends ConsumerWidget {
  final ChatMessage message;
  final bool isMe;

  const ChatDetailsMessageBubbleWidget({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final localeKey = ref.watch(
      localeNameProvider,
    );

    return Align(
      alignment: _getAlignment(),
      child: _buildMainColumn(
        context,
        localeKey,
      ),
    );
  }

  Widget _buildMainColumn(
    BuildContext context,
    String? localeKey,
  ) {
    return Container(
      margin: _getBubbleMargin(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: _getCrossAxisAlignment(),
        children: [
          _buildBubbleWithTail(
            context,
          ),
          const Gap(AppDimensions.marginOrPadding04),
          _buildMetadata(
            context,
            localeKey,
          ),
        ],
      ),
    );
  }

  Widget _buildBubbleWithTail(
    BuildContext context,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildBubbleContent(context),
        _buildTailNip(context),
      ],
    );
  }

  Widget _buildBubbleContent(
    BuildContext context,
  ) {
    return Container(
      padding: _getPadding(),
      decoration: _getBubbleDecoration(context),
      child: _buildMessageContent(context),
    );
  }

  Widget _buildMessageContent(
    BuildContext context,
  ) {
    if (message.type == ChatMessageType.image) {
      return _buildImageMessage(context);
    }
    return _buildTextMessage(context);
  }

  Widget _buildTextMessage(
    BuildContext context,
  ) {
    return AppTextWidget(
      message.content,
      textColor: isMe ? Colors.white : Colors.black87,
      fontSize: AppDimensions.fontSize14,
    );
  }

  Widget _buildImageMessage(
    BuildContext context,
  ) {
    return AppImageWidget(
      path: message.imageUrl,
      width: AppDimensions.width200,
      fit: BoxFit.cover,
      isRounded: true,
      radius: AppDimensions.radius12,
      disablePreview: false, // Allow previewing images
    );
  }

  Widget _buildMetadata(
    BuildContext context,
    String? localeKey,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isMe) ...[
          _buildReadStatus(
            context,
          ),
          const Gap(
            AppDimensions.marginOrPadding04,
          ),
        ],
        _buildTimestamp(
          context,
          localeKey,
        ),
      ],
    );
  }

  Widget _buildReadStatus(
    BuildContext context,
  ) {
    return Icon(
      message.isRead ? Icons.done_all : Icons.done,
      size: AppDimensions.iconSize14,
      color: message.isRead ? context.theme.colorScheme.primary : context.theme.colorScheme.outline,
    );
  }

  Widget _buildTimestamp(
    BuildContext context,
    String? localeKey,
  ) {
    return AppTextWidget(
      DateFormat(
        'hh:mm a',
        localeKey,
      ).format(
        message.createdAt,
      ),
      textColor: context.theme.colorScheme.outline,
      fontSize: AppDimensions.fontSize10,
    );
  }

  Widget _buildTailNip(
    BuildContext context,
  ) {
    return Positioned(
      top: 0,
      left: isMe ? -6 : null, // Increase overlap
      right: !isMe ? -6 : null, // Increase overlap
      child: CustomPaint(
        painter: _BubbleTailPainter(
          color: _getBubbleColor(context),
          isMe: isMe,
          borderColor: !isMe ? context.theme.colorScheme.outlineVariant : null,
        ),
        size: const Size(8, 6), // Slightly larger for better slope
      ),
    );
  }

  // --- Helper Methods for Styling ---

  Alignment _getAlignment() {
    // AS PER USER REQUEST: Mine is on the LEFT, His is on the RIGHT
    return isMe ? Alignment.centerLeft : Alignment.centerRight;
  }

  CrossAxisAlignment _getCrossAxisAlignment() {
    return isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start;
  }

  EdgeInsetsDirectional _getBubbleMargin() {
    return EdgeInsetsDirectional.only(
      bottom: AppDimensions.marginOrPadding12,
      start: !isMe ? AppDimensions.marginOrPadding20 : AppDimensions.zero,
      end: isMe ? AppDimensions.marginOrPadding20 : AppDimensions.zero,
    );
  }

  EdgeInsets _getPadding() {
    if (message.type == ChatMessageType.image) {
      return EdgeInsets.zero;
    }
    return const EdgeInsets.symmetric(
      horizontal: AppDimensions.marginOrPadding12,
      vertical: AppDimensions.marginOrPadding08,
    );
  }

  BoxDecoration _getBubbleDecoration(
    BuildContext context,
  ) {
    return BoxDecoration(
      color: _getBubbleColor(context),
      borderRadius: _getBorderRadius(context),
      border: !isMe
          ? Border.all(
              color: context.theme.colorScheme.outlineVariant,
              width: 0.5,
            )
          : null,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 2,
          offset: const Offset(0, 1),
        ),
      ],
    );
  }

  Color _getBubbleColor(
    BuildContext context,
  ) {
    // Mine is filled (dark grey), His is white
    return isMe ? Colors.grey[700]! : Colors.white;
  }

  BorderRadius _getBorderRadius(
    BuildContext context,
  ) {
    return BorderRadius.only(
      topLeft: isMe ? Radius.zero : const Radius.circular(AppDimensions.radius12),
      topRight: !isMe ? Radius.zero : const Radius.circular(AppDimensions.radius12),
      bottomLeft: const Radius.circular(AppDimensions.radius12),
      bottomRight: const Radius.circular(AppDimensions.radius12),
    );
  }
}

class _BubbleTailPainter extends CustomPainter {
  final Color color;
  final bool isMe;
  final Color? borderColor;

  _BubbleTailPainter({
    required this.color,
    required this.isMe,
    this.borderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    if (isMe) {
      // Shape for ME (Left side) - Triangular nip
      path.moveTo(size.width, 0);
      path.lineTo(0, 0);
      path.lineTo(size.width, size.height);
      path.close();
    } else {
      // Shape for HIM (Right side) - Triangular nip
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(0, size.height);
      path.close();
    }

    canvas.drawPath(path, paint);

    if (borderColor != null) {
      final borderPaint = Paint()
        ..color = borderColor!
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      final borderPath = Path();
      if (isMe) {
        // Draw only the upper and outer sloped edge
        borderPath.moveTo(size.width, size.height);
        borderPath.lineTo(0, 0);
        borderPath.lineTo(size.width, 0);
      } else {
        // Draw only the upper and outer sloped edge
        borderPath.moveTo(0, size.height);
        borderPath.lineTo(size.width, 0);
        borderPath.lineTo(0, 0);
      }
      canvas.drawPath(borderPath, borderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _BubbleTailPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.isMe != isMe || oldDelegate.borderColor != borderColor;
  }
}
