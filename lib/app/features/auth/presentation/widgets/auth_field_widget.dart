import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Text field of the auth screens: a label above a softly filled field whose focus ring
/// grows out of the border, an icon that warms up with focus, and an error line that
/// slides in under it. Mirrors the parameters of AppLabelValueWidget + AppTextFieldWidget
/// so field views can switch to it without touching their logic.
class AuthFieldWidget extends StatefulWidget {
  final String label;
  final bool isRequired;
  final String? description;
  final Color? descriptionColor;

  final TextEditingController? textController;
  final String? text;
  final String? hintText;
  final IconData? prefixIconData;
  final IconData? suffixIconData;
  final VoidCallback? onSuffixIconTap;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool isEnabled;
  final bool readOnly;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final void Function(String text)? onFieldSubmitted;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextAlign textAlign;
  final TextDirection? textDirection;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;

  const AuthFieldWidget({
    super.key,
    this.label = '',
    this.isRequired = false,
    this.description,
    this.descriptionColor,
    this.textController,
    this.text,
    this.hintText,
    this.prefixIconData,
    this.suffixIconData,
    this.onSuffixIconTap,
    this.suffixIcon,
    this.obscureText = false,
    this.isEnabled = true,
    this.readOnly = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.onFieldSubmitted,
    this.onChanged,
    this.onTap,
    this.maxLines = 1,
    this.minLines = 1,
    this.maxLength,
    this.textAlign = TextAlign.start,
    this.textDirection,
    this.inputFormatters,
    this.focusNode,
  });

  @override
  State<AuthFieldWidget> createState() => _AuthFieldWidgetState();
}

class _AuthFieldWidgetState extends State<AuthFieldWidget> {
  late final FocusNode _focus = widget.focusNode ?? FocusNode();
  late final TextEditingController _controller = widget.textController ?? TextEditingController(text: widget.text ?? '');

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocus);
    _syncText(widget.text);
  }

  /// Controllers that come from hooks write back into providers when their text changes,
  /// so external values are applied after the frame, never during build.
  void _syncText(String? text) {
    if (text == null || text == _controller.text) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || text == _controller.text) return;
      _controller.value = TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
    });
  }

  void _onFocus() => setState(() {});

  @override
  void didUpdateWidget(covariant AuthFieldWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Values pushed from the controller (e.g. the demo account) land in the field
    if (widget.text != oldWidget.text) _syncText(widget.text);
  }

  @override
  void dispose() {
    _focus.removeListener(_onFocus);
    if (widget.focusNode == null) _focus.dispose();
    if (widget.textController == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final focused = _focus.hasFocus;
    final hasError = widget.description != null && widget.description!.isNotEmpty;
    final accent = hasError ? (widget.descriptionColor ?? scheme.error) : scheme.primary;
    final multiline = (widget.maxLines ?? 2) > 1;

    final border = hasError
        ? accent.withValues(alpha: 0.8)
        : focused
            ? accent
            : scheme.onSurface.withValues(alpha: 0.07);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Row(
              children: [
                AnimatedDefaultTextStyle(
                  duration: AppMotion.medium,
                  style: TextStyle(
                    fontFamily: DefaultTextStyle.of(context).style.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: focused ? accent : scheme.onSurface.withValues(alpha: 0.7),
                  ),
                  child: Text(widget.label),
                ),
                if (widget.isRequired) ...[
                  const SizedBox(width: 5),
                  Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(color: scheme.tertiary, shape: BoxShape.circle),
                  ),
                ],
              ],
            ),
          ),
        AnimatedContainer(
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          decoration: BoxDecoration(
            color: focused ? scheme.surface : scheme.onSurface.withValues(alpha: widget.isEnabled ? 0.045 : 0.025),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: border, width: focused || hasError ? 1.5 : 1),
            boxShadow: [
              // The focus ring: a soft halo that blooms out of the border
              BoxShadow(
                color: accent.withValues(alpha: focused ? 0.16 : 0),
                spreadRadius: focused ? 4 : 0,
                blurRadius: 0,
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: multiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              if (widget.prefixIconData != null)
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 16, top: multiline ? 16 : 0),
                  child: TweenAnimationBuilder<Color?>(
                    duration: AppMotion.medium,
                    tween: ColorTween(end: focused || hasError ? accent : scheme.onSurface.withValues(alpha: 0.38)),
                    builder: (context, color, _) => Icon(widget.prefixIconData, size: 20, color: color),
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focus,
                  enabled: widget.isEnabled,
                  readOnly: widget.readOnly,
                  obscureText: widget.obscureText,
                  obscuringCharacter: '•',
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  onSubmitted: widget.onFieldSubmitted,
                  onChanged: widget.onChanged,
                  onTap: widget.onTap,
                  maxLines: widget.obscureText ? 1 : widget.maxLines,
                  minLines: widget.obscureText ? 1 : widget.minLines,
                  maxLength: widget.maxLength,
                  textAlign: widget.textAlign,
                  textDirection: widget.textDirection,
                  inputFormatters: widget.inputFormatters,
                  cursorColor: scheme.primary,
                  cursorRadius: const Radius.circular(2),
                  style: TextStyle(
                    fontSize: 15.5,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                    color: widget.isEnabled ? scheme.onSurface : scheme.onSurface.withValues(alpha: 0.4),
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    filled: false,
                    counterText: '',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    hintText: widget.hintText?.trim().isEmpty == true ? null : widget.hintText,
                    hintStyle: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: scheme.onSurface.withValues(alpha: 0.32)),
                    contentPadding: EdgeInsetsDirectional.only(start: widget.prefixIconData != null ? 12 : 18, end: 12, top: 17, bottom: 17),
                  ),
                ),
              ),
              if (widget.suffixIcon != null)
                widget.suffixIcon!
              else if (widget.suffixIconData != null)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: widget.onSuffixIconTap,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4, end: 14, top: 12, bottom: 12),
                    child: AnimatedSwitcher(
                      duration: AppMotion.medium,
                      transitionBuilder: (child, animation) => RotationTransition(
                        turns: Tween(begin: 0.75, end: 1.0).animate(animation),
                        child: FadeTransition(opacity: animation, child: child),
                      ),
                      child: Icon(
                        widget.suffixIconData,
                        key: ValueKey(widget.suffixIconData),
                        size: 20,
                        color: scheme.onSurface.withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        AnimatedSize(
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          alignment: AlignmentDirectional.topStart,
          child: AnimatedSwitcher(
            duration: AppMotion.medium,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, -0.4), end: Offset.zero).animate(animation),
                child: child,
              ),
            ),
            child: hasError
                ? Padding(
                    key: ValueKey(widget.description),
                    padding: const EdgeInsetsDirectional.only(start: 6, top: 8),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline_rounded, size: 14, color: accent),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            widget.description!,
                            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: accent),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox(key: ValueKey('none'), width: double.infinity),
          ),
        ),
      ],
    );
  }
}
