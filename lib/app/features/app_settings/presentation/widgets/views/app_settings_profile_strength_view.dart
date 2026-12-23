import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/motion/app_count_up_text.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';

import '../../values/account_texts.dart';

class _StrengthItem {
  final String label;
  final IconData icon;
  final bool done;
  final bool isSecurity;

  const _StrengthItem(this.label, this.icon, this.done, {this.isSecurity = false});
}

/// Profile strength: a ring that fills to how complete the profile is, and the missing pieces
/// as small chips that lead to where they can be filled. A marketplace runs on trust, so this
/// nudges sellers to finish their profile.
class AppSettingsProfileStrengthView extends StatelessWidget {
  final AuthUserData user;
  final VoidCallback onEditProfile;
  final VoidCallback onSecurity;

  const AppSettingsProfileStrengthView({
    super.key,
    required this.user,
    required this.onEditProfile,
    required this.onSecurity,
  });

  List<_StrengthItem> _items(AccountTexts texts) => [
        _StrengthItem(texts.addPhoto, Icons.photo_camera_outlined, (user.profilePictureUri ?? '').isNotEmpty),
        _StrengthItem(texts.addBio, Icons.notes_rounded, user.bio.trim().isNotEmpty),
        _StrengthItem(texts.addResidence, Icons.place_outlined, user.residenceLocation.trim().isNotEmpty || user.governorate != null),
        _StrengthItem(texts.addBirthDate, Icons.cake_outlined, user.dateOfBirth != null),
        _StrengthItem(texts.verifyEmail, Icons.mark_email_read_outlined, (user.emailVerifiedAt ?? '').isNotEmpty),
        _StrengthItem(texts.enableTwoFactor, Icons.shield_outlined, user.isTwoFactorAuthEnabled, isSecurity: true),
      ];

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AccountTexts.of(context);
    final items = _items(texts);
    final done = items.where((e) => e.done).length;
    final fraction = done / items.length;
    final percent = (fraction * 100).round();
    final missing = items.where((e) => !e.done).toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 54,
                height: 54,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: fraction),
                  duration: const Duration(milliseconds: 1300),
                  curve: AppMotion.emphasized,
                  builder: (context, t, _) => CustomPaint(
                    painter: _RingPainter(
                      t: t,
                      track: scheme.onSurface.withValues(alpha: 0.07),
                      from: scheme.primary,
                      to: scheme.tertiary,
                    ),
                    child: Center(
                      child: AppCountUpText(
                        value: percent,
                        format: (v) => '${v.round()}%',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: scheme.onSurface),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      texts.profileStrength,
                      style: TextStyle(fontSize: 15.5, height: 1.3, fontWeight: FontWeight.w800, color: scheme.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      texts.profileStrengthHint(percent),
                      style: TextStyle(fontSize: 12.5, height: 1.4, color: scheme.onSurface.withValues(alpha: 0.55)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (missing.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < missing.length; i++)
                  _MissingChip(
                    item: missing[i],
                    index: i,
                    onTap: missing[i].isSecurity ? onSecurity : onEditProfile,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _MissingChip extends StatelessWidget {
  final _StrengthItem item;
  final int index;
  final VoidCallback onTap;

  const _MissingChip({
    required this.item,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: AppMotion.slow + AppMotion.stagger * (index + 4),
      curve: const Interval(0.35, 1, curve: AppMotion.softBack),
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.scale(scale: 0.8 + 0.2 * t, child: child),
      ),
      child: AppPressable(
        onTap: onTap,
        pressedScale: 0.94,
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 7, 12, 7),
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.12)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_rounded, size: 15, color: scheme.primary),
              const SizedBox(width: 4),
              Text(
                item.label,
                style: TextStyle(fontSize: 12.5, height: 1.2, fontWeight: FontWeight.w700, color: scheme.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double t;
  final Color track;
  final Color from;
  final Color to;

  _RingPainter({
    required this.t,
    required this.track,
    required this.from,
    required this.to,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 5.0;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2);
    canvas.drawArc(arcRect, 0, 2 * math.pi, false, Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track);
    if (t <= 0) return;
    final sweep = 2 * math.pi * t;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: sweep,
        colors: [from, Color.lerp(from, to, 0.85)!],
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect);
    canvas.drawArc(arcRect, -math.pi / 2, sweep, false, paint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) => oldDelegate.t != t || oldDelegate.from != from;
}
