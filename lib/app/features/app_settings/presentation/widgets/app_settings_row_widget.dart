import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// One settings row: a tinted icon tile, a title with an optional line under it, and a trailing
/// widget (chevron by default). Pressing washes the row softly and sinks the icon tile.
class AppSettingsRowWidget extends StatefulWidget {
  final IconData icon;
  final Color? tint;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final bool showChevron;
  final int badge;
  final bool destructive;
  final VoidCallback? onTap;

  /// Replaces the icon tile's icon with any widget (for morphing icons).
  final Widget? leading;

  const AppSettingsRowWidget({
    super.key,
    required this.icon,
    required this.title,
    this.tint,
    this.subtitle,
    this.trailing,
    this.showChevron = true,
    this.badge = 0,
    this.destructive = false,
    this.onTap,
    this.leading,
  });

  @override
  State<AppSettingsRowWidget> createState() => _AppSettingsRowWidgetState();
}

class _AppSettingsRowWidgetState extends State<AppSettingsRowWidget> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tint = widget.destructive ? scheme.error : (widget.tint ?? scheme.primary);
    final enabled = widget.onTap != null;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: enabled ? (_) => _setPressed(true) : null,
      onTapUp: enabled ? (_) => _setPressed(false) : null,
      onTapCancel: () => _setPressed(false),
      onTap: enabled
          ? () {
              HapticFeedback.selectionClick();
              widget.onTap!();
            }
          : null,
      child: AnimatedContainer(
        duration: _pressed ? AppMotion.instant : AppMotion.medium,
        curve: AppMotion.standard,
        color: _pressed ? scheme.onSurface.withValues(alpha: 0.04) : scheme.onSurface.withValues(alpha: 0),
        padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
        constraints: const BoxConstraints(minHeight: 60),
        child: Row(
          children: [
            AnimatedScale(
              scale: _pressed ? 0.88 : 1,
              duration: _pressed ? AppMotion.quick : AppMotion.slow,
              curve: _pressed ? AppMotion.standard : AppMotion.softBack,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: isDark ? 0.20 : 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: widget.leading ?? Icon(widget.icon, size: 19, color: tint),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                      color: widget.destructive ? scheme.error : scheme.onSurface,
                    ),
                  ),
                  if (widget.subtitle != null) ...[
                    const SizedBox(height: 2),
                    AnimatedSwitcher(
                      duration: AppMotion.medium,
                      switchInCurve: AppMotion.emphasizedDecelerate,
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(animation),
                          child: child,
                        ),
                      ),
                      layoutBuilder: (current, previous) => Stack(
                        alignment: AlignmentDirectional.centerStart,
                        children: [...previous, if (current != null) current],
                      ),
                      child: Text(
                        widget.subtitle!,
                        key: ValueKey(widget.subtitle),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5, height: 1.35, color: scheme.onSurface.withValues(alpha: 0.5)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (widget.badge > 0) ...[
              const SizedBox(width: 8),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: AppMotion.slow,
                curve: AppMotion.softBack,
                builder: (context, t, child) => Transform.scale(scale: t, child: child),
                child: Container(
                  constraints: const BoxConstraints(minWidth: 22),
                  height: 22,
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.tertiary,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    widget.badge > 99 ? '99+' : '${widget.badge}',
                    style: const TextStyle(fontSize: 11.5, height: 1.2, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                ),
              ),
            ],
            if (widget.trailing != null) ...[
              const SizedBox(width: 10),
              widget.trailing!,
            ] else if (widget.showChevron && enabled) ...[
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: scheme.onSurface.withValues(alpha: 0.28),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
