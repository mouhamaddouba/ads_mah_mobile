import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Compact number field of the filter sheet: a small caption inside a soft capsule, the ring
/// warming up on focus, and an error line that slides in under it.
class AdsFilterPriceFieldWidget extends StatefulWidget {
  final TextEditingController controller;
  final String caption;
  final String? error;

  const AdsFilterPriceFieldWidget({
    super.key,
    required this.controller,
    required this.caption,
    this.error,
  });

  @override
  State<AdsFilterPriceFieldWidget> createState() => _AdsFilterPriceFieldWidgetState();
}

class _AdsFilterPriceFieldWidgetState extends State<AdsFilterPriceFieldWidget> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final focused = _focus.hasFocus;
    final hasError = widget.error != null;
    final ring = hasError
        ? scheme.error
        : focused
            ? scheme.primary
            : scheme.onSurface.withValues(alpha: 0.10);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: ring, width: focused || hasError ? 1.4 : 1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.caption,
                style: TextStyle(fontSize: 11, height: 1.2, fontWeight: FontWeight.w700, color: scheme.onSurface.withValues(alpha: 0.45)),
              ),
              TextField(
                controller: widget.controller,
                focusNode: _focus,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                maxLines: 1,
                style: TextStyle(fontSize: 15, height: 1.3, fontWeight: FontWeight.w700, color: scheme.onSurface),
                cursorColor: scheme.primary,
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                  hintText: '0',
                  hintStyle: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.25)),
                ),
              ),
            ],
          ),
        ),
        AnimatedSize(
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          child: hasError
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(start: 6, top: 6),
                  child: Text(widget.error!, style: TextStyle(fontSize: 12, color: scheme.error)),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
