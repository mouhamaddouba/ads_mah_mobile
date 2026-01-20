import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../auth/providers/auth_service_provider.dart';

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
    final authService = ref.watch(authServiceProvider);

    return Align(
      alignment: _getAlignment(),
      child: FutureBuilder<String?>(
        future: authService.token,
        builder: (context, snapshot) {
          final token = snapshot.data;
          return _buildMainColumn(
            context,
            localeKey,
            token,
          );
        },
      ),
    );
  }

  Widget _buildMainColumn(
    BuildContext context,
    String? localeKey,
    String? token,
  ) {
    return Container(
      margin: _getBubbleMargin(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: _getCrossAxisAlignment(),
        children: [
          _buildBubbleWithTail(
            context,
            token,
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
    String? token,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildBubbleContent(context, token),
        _buildTailNip(context),
      ],
    );
  }

  Widget _buildBubbleContent(
    BuildContext context,
    String? token,
  ) {
    return Container(
      padding: _getPadding(),
      decoration: _getBubbleDecoration(context),
      child: _buildMessageContent(context, token),
    );
  }

  Widget _buildMessageContent(
    BuildContext context,
    String? token,
  ) {
    if (message.type == ChatMessageType.image) {
      return _buildImageMessage(context, token);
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
    String? token,
  ) {
    final imageUrl = message.imageUrl;
    final filename = (imageUrl != null && imageUrl.contains('/')) ? imageUrl.split('/').last : imageUrl;

    final path = '${AppUrls.serverUrl}/api/user/message/${message.id}/$filename';

    return AppRippleWidget(
      onTap: () {
        debugPrint(
          'Image clicked $path',
        );
      },
      child: AppImageWidget(
        path: path,
        width: AppDimensions.width200,
        height: AppDimensions.height150,
        fit: BoxFit.cover,
        borderRadius: _getBorderRadius(context), // Pass custom radius here
        isRounded: true,
        radius: AppDimensions.radius12,
        disablePreview: true, // Allow previewing images
      ),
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
    if (message.status == MessageStatus.loading) {
      return SizedBox(
        width: AppDimensions.iconSize12,
        height: AppDimensions.iconSize12,
        child: CircularProgressIndicator(
          strokeWidth: 1.5,
          color: context.theme.colorScheme.outline,
        ),
      );
    }

    if (message.status == MessageStatus.error) {
      return Icon(
        Icons.error_outline,
        size: AppDimensions.iconSize14,
        color: Colors.red,
      );
    }

    final isSeen = message.status == MessageStatus.seen;
    return Icon(
      isSeen ? Icons.done_all : Icons.done,
      size: AppDimensions.iconSize14,
      color: isSeen ? Colors.blue : context.theme.colorScheme.outline,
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
      left: isMe ? -6 : null, // Tail on the left for ME
      right: !isMe ? -6 : null, // Tail on the right for HIM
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
        // Draw only the upper and outer sloped edge (Left side)
        borderPath.moveTo(size.width, size.height);
        borderPath.lineTo(0, 0);
        borderPath.lineTo(size.width, 0);
      } else {
        // Draw only the upper and outer sloped edge (Right side)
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
