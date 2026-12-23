import 'package:flutter/material.dart';

class AdTitleWidget extends StatelessWidget {
  final String? title;

  const AdTitleWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Text(
      title ?? '',
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}