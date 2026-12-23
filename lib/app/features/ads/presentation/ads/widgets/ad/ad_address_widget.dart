import 'package:flutter/material.dart';

class AdAddressWidget extends StatelessWidget {
  final String? address;

  const AdAddressWidget({
    super.key,
    required this.address,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final muted = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.55);
    return Row(
      children: [
        Icon(Icons.place_outlined, size: 14, color: muted),
        const SizedBox(width: 3),
        Expanded(
          child: Text(
            address ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: muted, height: 1.3),
          ),
        ),
      ],
    );
  }
}
