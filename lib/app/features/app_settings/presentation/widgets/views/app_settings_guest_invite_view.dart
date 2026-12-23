import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';

import '../../values/account_texts.dart';

/// Invitation card for guests: deep pistachio paper with a few marketplace icons drifting
/// in slow orbits behind the words, what signing in gives, and two ways in.
class AppSettingsGuestInviteView extends StatefulWidget {
  final VoidCallback onSignIn;
  final VoidCallback onCreateAccount;

  const AppSettingsGuestInviteView({
    super.key,
    required this.onSignIn,
    required this.onCreateAccount,
  });

  @override
  State<AppSettingsGuestInviteView> createState() => _AppSettingsGuestInviteViewState();
}

class _AppSettingsGuestInviteViewState extends State<AppSettingsGuestInviteView> with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(vsync: this, duration: const Duration(seconds: 9))..repeat();

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final texts = AccountTexts.of(context);
    final base = isDark ? const Color(0xFF1F6E54) : scheme.primary;
    const ink = Colors.white;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            Color.lerp(base, Colors.black, 0.08)!,
            base,
            Color.lerp(base, scheme.tertiary, 0.28)!,
          ],
          stops: const [0, 0.55, 1],
        ),
        boxShadow: [
          BoxShadow(
            color: base.withValues(alpha: 0.30),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Drifting marketplace icons
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _drift,
              builder: (context, _) => CustomPaint(painter: _DriftPainter(t: _drift.value)),
            ),
          ),
          for (final (i, icon) in [Icons.directions_car_filled_rounded, Icons.chair_rounded, Icons.smartphone_rounded, Icons.home_rounded].indexed)
            AnimatedBuilder(
              animation: _drift,
              builder: (context, child) {
                final a = (_drift.value + i / 4) * 2 * math.pi;
                return PositionedDirectional(
                  end: 18 + i * 22 + math.cos(a) * 8,
                  top: 18 + (i.isEven ? 0 : 42) + math.sin(a) * 6,
                  child: Transform.rotate(angle: math.sin(a) * 0.12, child: child),
                );
              },
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: ink.withValues(alpha: 0.10 + 0.03 * i),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: ink.withValues(alpha: 0.12)),
                ),
                child: Icon(icon, size: 19, color: ink.withValues(alpha: 0.85)),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: ink.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person_rounded, color: ink, size: 24),
                ),
                const SizedBox(height: 54),
                Text(
                  texts.guestTitle,
                  style: const TextStyle(fontSize: 21, height: 1.3, fontWeight: FontWeight.w800, color: ink),
                ),
                const SizedBox(height: 6),
                Text(
                  texts.guestMessage,
                  style: TextStyle(fontSize: 13.5, height: 1.55, color: ink.withValues(alpha: 0.82)),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (icon, label) in [
                      (Icons.campaign_outlined, texts.guestPerkPublish),
                      (Icons.favorite_border_rounded, texts.guestPerkSave),
                      (Icons.chat_bubble_outline_rounded, texts.guestPerkChat),
                    ])
                      Container(
                        padding: const EdgeInsetsDirectional.fromSTEB(9, 6, 11, 6),
                        decoration: BoxDecoration(
                          color: ink.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 14, color: ink),
                            const SizedBox(width: 5),
                            Text(label, style: const TextStyle(fontSize: 12, height: 1.2, fontWeight: FontWeight.w700, color: ink)),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: AppPressable(
                        key: const ValueKey('account-guest-sign-in'),
                        onTap: widget.onSignIn,
                        child: Container(
                          height: 50,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFFFFFDF9) : scheme.surface,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Text(
                            texts.signIn,
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: base),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: AppPressable(
                        onTap: widget.onCreateAccount,
                        child: Container(
                          height: 50,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: ink.withValues(alpha: 0.45), width: 1.2),
                          ),
                          child: Text(
                            texts.createAccount,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: ink),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DriftPainter extends CustomPainter {
  final double t;

  _DriftPainter({required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    // Two soft light pools that wander slowly across the card
    for (var i = 0; i < 2; i++) {
      final a = (t + i * 0.5) * 2 * math.pi;
      final c = Offset(
        size.width * (0.3 + 0.5 * i) + math.cos(a) * 30,
        size.height * (0.15 + 0.55 * i) + math.sin(a) * 20,
      );
      final r = size.width * 0.45;
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [Colors.white.withValues(alpha: 0.10), Colors.white.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DriftPainter oldDelegate) => oldDelegate.t != t;
}
