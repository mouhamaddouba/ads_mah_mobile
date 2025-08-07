import 'package:flutter/material.dart';

extension WidgetExtensions on Widget {
  Widget addPadding({
    double start = 0.0,
    double top = 0.0,
    double end = 0.0,
    double bottom = 0.0,
  }) {
    return _applySpacing(
      isPadding: true,
      start: start,
      top: top,
      end: end,
      bottom: bottom,
    );
  }

  Widget addMargin({
    double start = 0.0,
    double top = 0.0,
    double end = 0.0,
    double bottom = 0.0,
  }) {
    return _applySpacing(
      isPadding: false,
      start: start,
      top: top,
      end: end,
      bottom: bottom,
    );
  }

  Widget _applySpacing({
    required bool isPadding,
    double start = 0.0,
    double top = 0.0,
    double end = 0.0,
    double bottom = 0.0,
  }) {
    final isEmptyWidget = _isEmptyWidget(
      this,
    );
    final isNoSpacing = _isNoSpacing(
      start: start,
      top: top,
      end: end,
      bottom: bottom,
    );

    if (isEmptyWidget || isNoSpacing) {
      return this;
    }

    if (isPadding) {
      return Padding(
        padding: EdgeInsetsDirectional.only(
          start: start,
          top: top,
          end: end,
          bottom: bottom,
        ),
        child: this,
      );
    }

    return Container(
      margin: EdgeInsetsDirectional.only(
        start: start,
        top: top,
        end: end,
        bottom: bottom,
      ),
      child: this,
    );
  }

  bool _isNoSpacing({
    double start = 0.0,
    double top = 0.0,
    double end = 0.0,
    double bottom = 0.0,
  }) {
    return start == 0.0 && top == 0.0 && end == 0.0 && bottom == 0.0;
  }

  bool _isEmptyWidget(
    Widget? widget,
  ) {
    return widget == null || (widget is SizedBox && (widget.width == 0.0 || widget.height == 0.0)) || widget.runtimeType == Placeholder;
  }
}
