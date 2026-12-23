import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_image_path.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_texts.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../providers/chat_details_controller_provider.dart';

/// The ad the conversation is about, pinned at the top as a small ticket:
/// cover and price on the main part, a perforated stub that opens the ad.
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
    final chat = ref.watch(chatDetailsControllerProvider.select((value) => value.chat));
    if (chat == null) return const SizedBox.shrink();

    final scheme = context.theme.colorScheme;
    final texts = ChatTexts.of(context);
    final path = chatImagePath(chat.adImageUrl);
    final price = NumberFormat.decimalPattern('en').format(chat.adPrice);

    return AppSettleIn(
      offsetY: -12,
      child: AppPressable(
        pressedScale: 0.98,
        onTap: () {
          context.pushNamed(
            AppRouterEnum.adDetails.name,
            pathParameters: {
              AppRouterKeys.adId: chat.adId.toString(),
            },
          );
        },
        child: CustomPaint(
          painter: _TicketPainter(
            fill: scheme.surface,
            border: scheme.onSurface.withValues(alpha: 0.08),
            perforation: scheme.onSurface.withValues(alpha: 0.16),
            stubWidth: _stubWidth,
            rtl: Directionality.of(context) == TextDirection.rtl,
          ),
          child: SizedBox(
            height: 72,
            child: Row(
              children: [
                // Main part
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 10, end: 14),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: scheme.onSurface.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: path == null
                              ? Icon(Icons.sell_outlined, color: scheme.onSurface.withValues(alpha: 0.35))
                              : AppImageWidget(
                                  path: path,
                                  width: 52,
                                  height: 52,
                                  fit: BoxFit.cover,
                                  radius: 0,
                                  isPadding: false,
                                ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                texts.aboutThisAd,
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.45)),
                              ),
                              Text(
                                chat.adTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14, height: 1.35, fontWeight: FontWeight.w700, color: scheme.onSurface),
                              ),
                              Text(
                                '$price ${context.localization.sp}',
                                style: TextStyle(fontSize: 13, height: 1.3, fontWeight: FontWeight.w800, color: scheme.primary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Stub
                SizedBox(
                  width: _stubWidth,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.north_west_rounded, size: 18, color: scheme.primary),
                      const SizedBox(height: 2),
                      Text(
                        texts.viewAd,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: scheme.primary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

const double _stubWidth = 64;

class _TicketPainter extends CustomPainter {
  final Color fill;
  final Color border;
  final Color perforation;
  final double stubWidth;
  final bool rtl;

  _TicketPainter({
    required this.fill,
    required this.border,
    required this.perforation,
    required this.stubWidth,
    required this.rtl,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const radius = 20.0;
    const notch = 7.0;
    // The stub sits at the end of the row
    final cutX = rtl ? stubWidth : size.width - stubWidth;

    final body = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(radius)));
    final notches = Path()
      ..addOval(Rect.fromCircle(center: Offset(cutX, 0), radius: notch))
      ..addOval(Rect.fromCircle(center: Offset(cutX, size.height), radius: notch));
    final shape = Path.combine(PathOperation.difference, body, notches);

    canvas.drawShadow(shape, Colors.black.withValues(alpha: 0.25), 3, false);
    canvas.drawPath(shape, Paint()..color = fill);
    canvas.drawPath(
      shape,
      Paint()
        ..color = border
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );

    // Perforation
    final dash = Paint()
      ..color = perforation
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;
    for (var y = notch + 5; y < size.height - notch - 4; y += 7) {
      canvas.drawLine(Offset(cutX, y), Offset(cutX, y + 2.5), dash);
    }
  }

  @override
  bool shouldRepaint(covariant _TicketPainter old) =>
      old.fill != fill || old.border != border || old.perforation != perforation || old.rtl != rtl || old.stubWidth != stubWidth;
}
