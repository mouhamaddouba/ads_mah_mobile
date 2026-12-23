import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_scroll_reveal.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../ad_details/values/ad_details_texts.dart';
import 'models/ad_price_pulse.dart';

/// "مؤشر السعر": a calm card that shows where this ad's price sits among similar ads.
///
/// The comparable prices settle on the track like beads, then a marker leaves the median and
/// travels to this ad's price, lands with a small overshoot and keeps a slow heartbeat ripple.
class AdPricePulseView extends StatelessWidget {
  final AdPricePulse pulse;

  const AdPricePulseView({
    super.key,
    required this.pulse,
  });

  static Color toneOf(AdPricePulseVerdict verdict, ColorScheme scheme) => switch (verdict) {
        AdPricePulseVerdict.below => scheme.primary,
        AdPricePulseVerdict.typical => Color.lerp(scheme.primary, scheme.onSurface, 0.55)!,
        AdPricePulseVerdict.above => scheme.tertiary,
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AdDetailsTexts.of(context);
    final tone = toneOf(pulse.verdict, scheme);
    final muted = scheme.onSurface.withValues(alpha: 0.55);

    final verdict = switch (pulse.verdict) {
      AdPricePulseVerdict.below => texts.verdictBelow,
      AdPricePulseVerdict.typical => texts.verdictTypical,
      AdPricePulseVerdict.above => texts.verdictAbove,
    };
    final percent = (pulse.deltaFromMedian.abs() * 100).round();
    final delta = percent < 2
        ? texts.closeToMedian
        : pulse.deltaFromMedian < 0
            ? texts.cheaperThanMedian(percent)
            : texts.pricierThanMedian(percent);
    final caption = pulse.scope == AdPricePulseScope.category
        ? texts.comparedWithCategory(pulse.sampleSize)
        : texts.comparedWithSimilar(pulse.sampleSize);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
        boxShadow: [
          BoxShadow(
            color: tone.withValues(alpha: 0.08),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.monitor_heart_outlined, size: 18, color: tone),
              ),
              const Gap(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      texts.pricePulse,
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.3),
                    ),
                    Text(
                      caption,
                      style: TextStyle(fontSize: 12, color: muted, height: 1.3),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Gap(16),

          // Verdict
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: tone, shape: BoxShape.circle),
              ),
              const Gap(8),
              Flexible(
                child: Text(
                  verdict,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: tone, height: 1.3),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 16),
            child: Text(
              delta,
              style: TextStyle(fontSize: 13, color: muted, height: 1.4),
            ),
          ),

          const Gap(14),

          // Track
          AppScrollReveal(
            builder: (context, revealed) => _PulseTrack(
              pulse: pulse,
              tone: tone,
              play: revealed,
              medianLabel: texts.median,
              markerLabel: texts.thisAd,
            ),
          ),

          const Gap(4),

          // Ends
          Row(
            children: [
              Text(
                texts.compactPrice(pulse.min),
                style: TextStyle(fontSize: 12, color: muted, fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              Text(
                texts.compactPrice(pulse.max),
                style: TextStyle(fontSize: 12, color: muted, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PulseTrack extends StatefulWidget {
  final AdPricePulse pulse;
  final Color tone;
  final bool play;
  final String medianLabel;
  final String markerLabel;

  const _PulseTrack({
    required this.pulse,
    required this.tone,
    required this.play,
    required this.medianLabel,
    required this.markerLabel,
  });

  @override
  State<_PulseTrack> createState() => _PulseTrackState();
}

class _PulseTrackState extends State<_PulseTrack> with TickerProviderStateMixin {
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1700),
  );

  late final AnimationController _heartbeat = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  @override
  void initState() {
    super.initState();
    _intro.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) _heartbeat.repeat();
    });
    if (widget.play) _start();
  }

  @override
  void didUpdateWidget(covariant _PulseTrack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.play && !oldWidget.play) _start();
  }

  void _start() {
    Future<void>.delayed(const Duration(milliseconds: 120), () {
      if (mounted) _intro.forward();
    });
  }

  @override
  void dispose() {
    _intro.dispose();
    _heartbeat.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return RepaintBoundary(
      child: SizedBox(
        height: 78,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: Listenable.merge([_intro, _heartbeat]),
          builder: (context, _) => CustomPaint(
            painter: _PulseTrackPainter(
              pulse: widget.pulse,
              intro: _intro.value,
              heartbeat: _heartbeat.isAnimating ? _heartbeat.value : -1,
              tone: widget.tone,
              scheme: scheme,
              rtl: rtl,
              medianLabel: widget.medianLabel,
              markerLabel: widget.markerLabel,
              textDirection: Directionality.of(context),
              fontFamily: DefaultTextStyle.of(context).style.fontFamily,
            ),
          ),
        ),
      ),
    );
  }
}

class _PulseTrackPainter extends CustomPainter {
  final AdPricePulse pulse;
  final double intro;
  final double heartbeat;
  final Color tone;
  final ColorScheme scheme;
  final bool rtl;
  final String medianLabel;
  final String markerLabel;
  final TextDirection textDirection;
  final String? fontFamily;

  _PulseTrackPainter({
    required this.pulse,
    required this.intro,
    required this.heartbeat,
    required this.tone,
    required this.scheme,
    required this.rtl,
    required this.medianLabel,
    required this.markerLabel,
    required this.textDirection,
    required this.fontFamily,
  });

  static const _barY = 34.0;
  static const _barHeight = 6.0;
  static const _pad = 10.0;

  // Phases of the intro
  double _phase(double from, double to, [Curve curve = Curves.linear]) => curve.transform(((intro - from) / (to - from)).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width - _pad * 2;
    double xOf(double p) => _pad + (rtl ? (1 - p) : p) * width;

    final barReveal = _phase(0, 0.35, AppMotion.emphasizedDecelerate);
    final beadsT = _phase(0.12, 0.5);
    final travel = _phase(0.32, 1.0, AppMotion.softBack);
    final markerIn = _phase(0.26, 0.42, Curves.easeOut);

    // Typical band
    final bandRect = Rect.fromLTRB(
      math.min(xOf(pulse.typicalStart), xOf(pulse.typicalEnd)),
      _barY - 11,
      math.max(xOf(pulse.typicalStart), xOf(pulse.typicalEnd)),
      _barY + 11,
    );
    if (bandRect.width > 1) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(bandRect, const Radius.circular(11)),
        Paint()..color = scheme.onSurface.withValues(alpha: 0.05 * barReveal),
      );
    }

    // Bar: grows from the cheap end, green (cheap) to saffron (pricey)
    final start = xOf(0);
    final end = xOf(0) + (xOf(1) - xOf(0)) * barReveal;
    final barRect = Rect.fromLTRB(math.min(start, end), _barY - _barHeight / 2, math.max(start, end), _barY + _barHeight / 2);
    if (barRect.width > 0.5) {
      final full = Rect.fromLTRB(_pad, _barY - _barHeight / 2, size.width - _pad, _barY + _barHeight / 2);
      final colors = [
        scheme.primary.withValues(alpha: 0.85),
        Color.lerp(scheme.primary, scheme.tertiary, 0.5)!.withValues(alpha: 0.55),
        scheme.tertiary.withValues(alpha: 0.9),
      ];
      canvas.drawRRect(
        RRect.fromRectAndRadius(barRect, const Radius.circular(_barHeight)),
        Paint()
          ..shader = LinearGradient(
            colors: rtl ? colors.reversed.toList() : colors,
          ).createShader(full),
      );
    }

    // Comparable prices settle like beads, one after the other
    final beads = pulse.comparables;
    for (var i = 0; i < beads.length; i++) {
      final local = ((beadsT * (beads.length + 2) - i) / 3).clamp(0.0, 1.0);
      if (local <= 0) continue;
      final eased = Curves.easeOutBack.transform(local);
      canvas.drawCircle(
        Offset(xOf(pulse.positionOf(beads[i])), _barY - (1 - eased) * 8),
        3.2 * eased.clamp(0.0, 1.2),
        Paint()..color = scheme.surface.withValues(alpha: local),
      );
      canvas.drawCircle(
        Offset(xOf(pulse.positionOf(beads[i])), _barY - (1 - eased) * 8),
        3.2 * eased.clamp(0.0, 1.2),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = scheme.onSurface.withValues(alpha: 0.28 * local),
      );
    }

    // Median tick and label
    final medianX = xOf(pulse.medianPosition);
    final medianAlpha = _phase(0.18, 0.4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(medianX, _barY - 2), width: 2, height: 20), const Radius.circular(1)),
      Paint()..color = scheme.onSurface.withValues(alpha: 0.55 * medianAlpha),
    );
    _label(
      canvas,
      size,
      medianLabel,
      medianX,
      0,
      TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: scheme.onSurface.withValues(alpha: 0.55 * medianAlpha)),
    );

    if (markerIn <= 0) return;

    // Marker travels from the median to this ad's price
    final markerX = medianX + (xOf(pulse.position) - medianX) * travel;
    final center = Offset(markerX, _barY);

    // Heartbeat ripple: two quick rings, then rest
    if (heartbeat >= 0) {
      for (final offset in const [0.0, 0.12]) {
        final t = ((heartbeat - offset) / 0.42).clamp(0.0, 1.0);
        if (t <= 0 || t >= 1) continue;
        final eased = Curves.easeOutCubic.transform(t);
        canvas.drawCircle(
          center,
          9 + 16 * eased,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2 * (1 - eased) + 0.4
            ..color = tone.withValues(alpha: 0.45 * (1 - eased)),
        );
      }
    }

    // Glow, ring, dot
    canvas.drawCircle(
      center.translate(0, 3),
      12 * markerIn,
      Paint()
        ..color = tone.withValues(alpha: 0.28 * markerIn)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawCircle(center, 10.5 * markerIn, Paint()..color = scheme.surface);
    canvas.drawCircle(center, 7 * markerIn, Paint()..color = tone);

    _label(
      canvas,
      size,
      markerLabel,
      markerX,
      _barY + 15,
      TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: tone.withValues(alpha: markerIn)),
    );
  }

  void _label(Canvas canvas, Size size, String text, double x, double y, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style.copyWith(fontFamily: fontFamily, height: 1.2)),
      textDirection: textDirection,
    )..layout();
    final double left = (x - painter.width / 2).clamp(0.0, math.max(0.0, size.width - painter.width)).toDouble();
    painter.paint(canvas, Offset(left, y));
  }

  @override
  bool shouldRepaint(_PulseTrackPainter oldDelegate) =>
      oldDelegate.intro != intro || oldDelegate.heartbeat != heartbeat || oldDelegate.tone != tone || oldDelegate.scheme != scheme;
}
