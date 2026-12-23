import 'package:flutter/material.dart';

/// Title of a section of the filter sheet: a small tinted icon tile and a bold label.
class AdsFilterHeaderWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget? trailing;

  const AdsFilterHeaderWidget({
    super.key,
    required this.title,
    this.icon = Icons.tune_rounded,
    this.trailing,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 16, color: scheme.primary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: TextStyle(fontSize: 15, height: 1.3, fontWeight: FontWeight.w800, color: scheme.onSurface),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
