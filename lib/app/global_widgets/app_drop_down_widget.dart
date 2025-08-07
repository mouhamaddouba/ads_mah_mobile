import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/utils/app_ui_utils.dart';
import '../core/values/app_dimensions.dart';
import 'app_ripple_widget.dart';

class AppDropDownWidget<T> extends StatefulWidget {
  final bool isEnabled;

  final Widget selectedItem;
  final List<T> items;
  final Widget Function(
    BuildContext context,
    int index,
  ) builder;

  final T? value;
  final ValueChanged<T?>? onChanged;

  final double radius;

  const AppDropDownWidget({
    super.key,
    this.isEnabled = true,
    required this.selectedItem,
    required this.items,
    required this.builder,
    this.value,
    this.onChanged,
    this.radius = AppDimensions.radius08,
  });

  @override
  _AppDropDownWidgetState<T> createState() => _AppDropDownWidgetState<T>();
}

class _AppDropDownWidgetState<T> extends State<AppDropDownWidget<T>> {
  final GlobalKey _key = GlobalKey();
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();

  T? _selected;

  bool _isHovered = false;
  bool _isFocused = false;

  bool _isOverlayShown = false;
  OverlayEntry? _overlay;
  FocusScopeNode? _focusScopeNode;

  @override
  void initState() {
    super.initState();

    if (widget.items.isNotEmpty) {
      _selected = widget.value == null
          ? widget.items.first
          : widget.items.firstWhereOrNull(
              (item) => item == widget.value,
            );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: widget.isEnabled
            ? () {
                _onTap(
                  context: context,
                );
              }
            : null,
        child: FocusableActionDetector(
          focusNode: _focusNode,
          mouseCursor: SystemMouseCursors.click,
          actions: {
            ActivateIntent: CallbackAction<Intent>(
              onInvoke: (_) => _onTap(
                context: context,
              ),
            ),
          },
          onShowFocusHighlight: (isFocused) => setState(
            () => _isFocused = isFocused,
          ),
          onShowHoverHighlight: (isHovered) => setState(
            () => _isHovered = isHovered,
          ),
          child: Container(
            key: _key,
            // color: _isHovered || _isFocused || _isOverlayShown ? context.theme.colorScheme.primary : AppColors.black02,
            child: widget.selectedItem,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    // _focusNode.dispose();
    // _focusScopeNode?.dispose();
  }

  OverlayEntry _createOverlay() {
    _focusScopeNode = FocusScopeNode();
    return OverlayEntry(
      builder: (
        BuildContext context,
      ) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _removeOverlay,
          child: Stack(
            children: [
              CompositedTransformFollower(
                offset: const Offset(
                  0,
                  AppDimensions.marginOrPadding06,
                ),
                link: _layerLink,
                showWhenUnlinked: false,
                targetAnchor: Alignment.bottomLeft,
                followerAnchor: Alignment.topLeft,
                child: Material(
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      widget.radius,
                    ),
                  ),
                  elevation: AppDimensions.elevation04,
                  color: Colors.transparent,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(
                      Radius.circular(
                        widget.radius,
                      ),
                    ),
                    child: FocusScope(
                      node: _focusScopeNode,
                      child: _createListItems(),
                      onKey: (
                        node,
                        event,
                      ) {
                        if (event.logicalKey == LogicalKeyboardKey.escape) {
                          _removeOverlay();
                        }

                        return KeyEventResult.ignored;
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _removeOverlay() {
    _overlay!.remove();
    _isOverlayShown = false;
    _focusScopeNode!.dispose();

    // FocusScope.of(
    //   context,
    // ).nextFocus();
  }

  Widget _createListItems() {
    final menuHeight = widget.items.length >= 4 ? 4 * AppDimensions.fieldHeight48 : widget.items.length * AppDimensions.fieldHeight48;

    final renderBox = _key.currentContext?.findRenderObject() as RenderBox;

    return Container(
      margin: const EdgeInsets.only(
        top: AppDimensions.zero,
      ),
      height: menuHeight,
      width: renderBox.size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(
            widget.radius,
          ),
        ),
        color: context.theme.colorScheme.surface,
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          for (int i = 0; i < widget.items.length; i++)
            AppRippleWidget(
              onTap: () {
                // if (widget.items[i] is AppTextWidget) {
                //   (widget.items[i] as AppTextWidget).onWidgetTap!();
                //
                //   return;
                // }

                _onListItemTap(
                  widget.items[i],
                );
              },
              child: widget.builder(
                context,
                i,
              ),
            ),
        ],
      ),
    );
  }

  void _onTap({
    required BuildContext context,
  }) {
    if (_isOverlayShown) {
      _removeOverlay();
    } else {
      _overlay = _createOverlay();

      Overlay.of(
        context,
      ).insert(
        _overlay!,
      );

      _isOverlayShown = true;

      // FocusScope.of(
      //   context,
      // ).setFirstFocus(
      //   _focusScopeNode!,
      // );
    }

    AppUiUtils.unFocusAll(
      context,
    );
  }

  void _onListItemTap(
    T item,
  ) {
    _removeOverlay();

    setState(
      () {
        _selected = item;
      },
    );

    widget.onChanged?.call(
      item,
    );
  }
}
