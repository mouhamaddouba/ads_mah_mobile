import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';

/// The search pill: a soft paper capsule whose border warms to the brand color and lifts a
/// little when focused; the magnifier leans in while typing and a clear button pops in.
class AdsSearchPillWidget extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;

  const AdsSearchPillWidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onSubmitted,
    required this.onClear,
  });

  @override
  State<AdsSearchPillWidget> createState() => _AdsSearchPillWidgetState();
}

class _AdsSearchPillWidgetState extends State<AdsSearchPillWidget> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
    widget.controller.addListener(_changed);
  }

  @override
  void didUpdateWidget(covariant AdsSearchPillWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_changed);
      widget.controller.addListener(_changed);
    }
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _focus.removeListener(_changed);
    widget.controller.removeListener(_changed);
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final focused = _focus.hasFocus;
    final hasText = widget.controller.text.isNotEmpty;

    return AnimatedContainer(
      duration: AppMotion.medium,
      curve: AppMotion.emphasized,
      height: 52,
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: focused ? scheme.primary.withValues(alpha: 0.55) : scheme.onSurface.withValues(alpha: 0.08),
          width: focused ? 1.4 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: (focused ? scheme.primary : Colors.black).withValues(alpha: focused ? 0.14 : (isDark ? 0.25 : 0.05)),
            blurRadius: focused ? 22 : 14,
            offset: Offset(0, focused ? 8 : 5),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          AnimatedRotation(
            turns: focused || hasText ? -0.04 : 0,
            duration: AppMotion.medium,
            curve: AppMotion.softBack,
            child: AnimatedScale(
              scale: focused ? 1.1 : 1,
              duration: AppMotion.medium,
              curve: AppMotion.softBack,
              child: Icon(
                Icons.search_rounded,
                size: 22,
                color: focused ? scheme.primary : scheme.onSurface.withValues(alpha: 0.45),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focus,
              textInputAction: TextInputAction.search,
              onSubmitted: widget.onSubmitted,
              maxLines: 1,
              style: TextStyle(fontSize: 15, height: 1.3, fontWeight: FontWeight.w600, color: scheme.onSurface),
              cursorColor: scheme.primary,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
                hintText: widget.hintText,
                hintStyle: TextStyle(fontSize: 15, height: 1.3, fontWeight: FontWeight.w500, color: scheme.onSurface.withValues(alpha: 0.38)),
              ),
            ),
          ),
          AnimatedSwitcher(
            duration: AppMotion.medium,
            switchInCurve: AppMotion.softBack,
            switchOutCurve: AppMotion.emphasizedAccelerate,
            transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: FadeTransition(opacity: animation, child: child)),
            child: hasText
                ? GestureDetector(
                    key: const ValueKey('clear'),
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.onClear,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: scheme.onSurface.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.close_rounded, size: 14, color: scheme.onSurface.withValues(alpha: 0.7)),
                      ),
                    ),
                  )
                : const SizedBox(key: ValueKey('none'), width: 14),
          ),
        ],
      ),
    );
  }
}
