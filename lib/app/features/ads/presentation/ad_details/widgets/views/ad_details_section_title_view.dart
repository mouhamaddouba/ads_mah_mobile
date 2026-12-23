import 'package:flutter/material.dart';

/// Small section heading: a tinted icon and a title, with optional trailing text.
class AdDetailsSectionTitleView extends StatelessWidget {
  final String title;
  final IconData icon;
  final String? trailing;

  const AdDetailsSectionTitleView({
    super.key,
    required this.title,
    required this.icon,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 19, color: scheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.3),
          ),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: TextStyle(fontSize: 13, color: scheme.onSurface.withValues(alpha: 0.5), fontWeight: FontWeight.w600),
          ),
      ],
    );
  }
}
