import 'package:flutter/material.dart';

/// A rounded paper card holding a few rows, with a small caption above it and hairlines
/// between the rows (inset past the leading icons, like the Claude iOS app settings).
class AppSettingsGroupWidget extends StatelessWidget {
  final String? title;
  final List<Widget> children;
  final Widget? footer;

  const AppSettingsGroupWidget({
    super.key,
    this.title,
    required this.children,
    this.footer,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final hairline = scheme.onSurface.withValues(alpha: 0.07);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6, bottom: 8),
            child: Text(
              title!,
              style: TextStyle(
                fontSize: 13,
                height: 1.3,
                fontWeight: FontWeight.w700,
                color: scheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: hairline),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 64),
                      child: Divider(height: 1, thickness: 1, color: hairline),
                    ),
                  children[i],
                ],
              ],
            ),
          ),
        ),
        if (footer != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6, top: 8, end: 6),
            child: DefaultTextStyle.merge(
              style: TextStyle(fontSize: 12.5, height: 1.5, color: scheme.onSurface.withValues(alpha: 0.5)),
              child: footer!,
            ),
          ),
      ],
    );
  }
}
