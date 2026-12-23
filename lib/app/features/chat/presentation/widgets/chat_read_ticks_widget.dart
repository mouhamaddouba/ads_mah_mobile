import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:flutter/material.dart';

/// Delivery ticks drawn as strokes.
///
/// Sending: one faint tick draws itself in. Sent: the tick is solid. Read: a second tick
/// draws in beside it while both warm up to the read color with a tiny lift.
class ChatReadTicksWidget extends StatefulWidget {
  final MessageStatus status;
  final Color color;
  final Color readColor;
  final double size;

  const ChatReadTicksWidget({
    super.key,
    required this.status,
    required this.color,
    required this.readColor,
    this.size = 16,
  });

  @override
  State<ChatReadTicksWidget> createState() => _ChatReadTicksWidgetState();
}

class _ChatReadTicksWidgetState extends State<ChatReadTicksWidget> with TickerProviderStateMixin {
  late final AnimationController _first = AnimationController(
    vsync: this,
    duration: AppMotion.slow,
    value: widget.status == MessageStatus.loading ? 0 : 1,
  );

  late final AnimationController _second = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
    value: widget.status == MessageStatus.seen ? 1 : 0,
  );

  @override
  void initState() {
    super.initState();
    if (widget.status == MessageStatus.loading) _first.animateTo(0.7, curve: AppMotion.emphasized);
  }

  @override
  void didUpdateWidget(covariant ChatReadTicksWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.status == widget.status) return;
    switch (widget.status) {
      case MessageStatus.loading:
        _first.value = 0;
        _first.animateTo(0.7, curve: AppMotion.emphasized);
        _second.value = 0;
      case MessageStatus.sent:
        _first.animateTo(1, duration: AppMotion.medium, curve: AppMotion.emphasized);
        _second.animateBack(0, duration: AppMotion.quick);
      case MessageStatus.seen:
        _first.animateTo(1, duration: AppMotion.quick, curve: AppMotion.emphasized);
        _second.forward(from: _second.value);
      case MessageStatus.error:
        break;
    }
  }

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_first, _second]),
      builder: (context, _) {
        final s = AppMotion.emphasized.transform(_second.value);
        // A small lift at the moment the message is read
        final lift = Curves.easeOut.transform((1 - (s - 0.5).abs() * 2).clamp(0.0, 1.0));
        final faint = widget.status == MessageStatus.loading;
        return Transform.translate(
          offset: Offset(0, -1.5 * lift),
          child: CustomPaint(
            size: Size(widget.size * 1.25, widget.size * 0.8),
            painter: _TicksPainter(
              first: _first.value,
              second: s,
              color: Color.lerp(widget.color.withValues(alpha: faint ? 0.5 : 0.9), widget.readColor, s)!,
            ),
          ),
        );
      },
    );
  }
}

class _TicksPainter extends CustomPainter {
  final double first;
  final double second;
  final Color color;

  _TicksPainter({required this.first, required this.second, required this.color});

  Path _partial(Path path, double t) {
    if (t >= 1) return path;
    final out = Path();
    for (final metric in path.computeMetrics()) {
      out.addPath(metric.extractPath(0, metric.length * t), Offset.zero);
    }
    return out;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / 20;
    final h = size.height / 12.8;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7 * w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final one = Path()
      ..moveTo(1.5 * w, 6.8 * h)
      ..lineTo(5.4 * w, 10.6 * h)
      ..lineTo(13 * w, 2.2 * h);
    if (first > 0) canvas.drawPath(_partial(one, first), paint);

    if (second > 0) {
      final two = Path()
        ..moveTo(8.2 * w, 9.2 * h)
        ..lineTo(9.6 * w, 10.6 * h)
        ..lineTo(17.6 * w, 2.2 * h);
      canvas.drawPath(_partial(two, second), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TicksPainter old) => old.first != first || old.second != second || old.color != color;
}
