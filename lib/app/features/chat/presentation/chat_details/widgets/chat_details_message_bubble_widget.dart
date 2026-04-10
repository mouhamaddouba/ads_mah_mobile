import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../auth/providers/auth_service_provider.dart';
import '../providers/chat_details_controller_provider.dart';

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
        builder: (
          context,
          snapshot,
        ) {
          final token = snapshot.data;

          // Main column with bubble and meta
          return _buildMainColumnWidget(
            context,
            ref,
            localeKey,
            token,
          );
        },
      ),
    );
  }

  // Bubble with tail and metadata
  Widget _buildMainColumnWidget(
    BuildContext context,
    WidgetRef ref,
    String? localeKey,
    String? token,
  ) {
    return Container(
      margin: _getBubbleMargin(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: _getCrossAxisAlignment(),
        children: [
          // Bubble content
          _buildBubbleWithTailWidget(
            context,
            token,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Message metadata
          _buildMetadataWidget(
            context,
            ref,
            localeKey,
          ),
        ],
      ),
    );
  }

  // Stack for bubble and tail
  Widget _buildBubbleWithTailWidget(
    BuildContext context,
    String? token,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Bubble body
        _buildBubbleContentWidget(
          context,
          token,
        ),

        // Tail nip
        _buildTailNipWidget(
          context,
        ),
      ],
    );
  }

  // Decorative bubble container
  Widget _buildBubbleContentWidget(
    BuildContext context,
    String? token,
  ) {
    return Container(
      padding: _getPadding(),
      decoration: _getBubbleDecoration(
        context,
      ),
      child: _buildMessageContentWidget(
        context,
        token,
      ),
    );
  }

  // Content dispatcher
  Widget _buildMessageContentWidget(
    BuildContext context,
    String? token,
  ) {
    if (message.type == ChatMessageType.image) {
      return _buildImageMessageWidget(
        context,
        token,
      );
    }

    return _buildTextMessageWidget(
      context,
    );
  }

  // Text content widget
  Widget _buildTextMessageWidget(
    BuildContext context,
  ) {
    return AppTextWidget(
      message.content,
      textColor: isMe ? AppColors.white01 : AppColors.black02,
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w700,
    );
  }

  // Image content widget
  Widget _buildImageMessageWidget(
    BuildContext context,
    String? token,
  ) {
    final String path;

    final imageUrl = message.imageUrl;

    if (message.id < 0) {
      // Optimistic message (local path)
      path = imageUrl ?? '';
    } else {
      path = imageUrl?.toChatImageUrl(
            messageId: message.id,
          ) ??
          '';
    }

    print('path $path');

    return AppImageWidget(
      path: path,
      pathsToPreview: [
        path,
      ],
      width: AppDimensions.width200,
      height: AppDimensions.height150,
      fit: BoxFit.cover,
      isRounded: true,
      radius: AppDimensions.radius12,
      borderRadius: _getBorderRadius(
        context,
      ), // Pass custom radius here
      headers: {
        'Authorization': 'Bearer $token',
      },
      disablePreview: false,
    );
  }

  // Row with seen status and time
  Widget _buildMetadataWidget(
    BuildContext context,
    WidgetRef ref,
    String? localeKey,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isMe) ...[
          // Read/Seen status icon
          _buildReadStatusWidget(
            context,
            ref,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),
        ],

        // Message time
        _buildTimestampWidget(
          context,
          localeKey,
        ),
      ],
    );
  }

  // Status indicator widget
  Widget _buildReadStatusWidget(
    BuildContext context,
    WidgetRef ref,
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
      return GestureDetector(
        onTap: () {
          ref.read(chatDetailsControllerProvider.notifier).retryMessage(
                message: message,
                onFailure: (msg, type) async {
                  context.showToast(msg);
                },
              );
        },
        child: Icon(
          Icons.error_outline,
          size: AppDimensions.iconSize14,
          color: AppColors.red02,
        ),
      );
    }

    final isSeen = message.status == MessageStatus.seen;

    return Icon(
      isSeen ? Icons.done_all : Icons.done,
      size: AppDimensions.iconSize14,
      color: isSeen ? AppColors.blue01 : context.theme.colorScheme.outline,
    );
  }

  // Formatted time widget
  Widget _buildTimestampWidget(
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

  // Tail triangle widget
  Widget _buildTailNipWidget(
    BuildContext context,
  ) {
    return Positioned(
      top: 0,
      left: isMe ? -6 : null, // Tail on the left for ME
      right: !isMe ? -6 : null, // Tail on the right for HIM
      child: CustomPaint(
        painter: _BubbleTailPainter(
          color: _getBubbleColor(
            context,
          ),
          isMe: isMe,
          borderColor: !isMe ? context.theme.colorScheme.outlineVariant : null,
        ),
        size: const Size(
          8,
          6,
        ), // Slightly larger for better slope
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
    // return isMe ? AppColors.black02 : AppColors.white01;
    return isMe ? context.theme.colorScheme.primary : AppColors.white01;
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
