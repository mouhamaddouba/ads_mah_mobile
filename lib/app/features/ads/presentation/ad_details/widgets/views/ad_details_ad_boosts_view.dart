import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_boost_enum.dart';
import '../../../../domain/entities/ad_boost.dart';
import '../../providers/ad_details_controller_provider.dart';

/// Boosts as glowing chips: a soft halo breathes behind each one and a sheen sweeps across them
/// from time to time, staggered so they never pulse in unison.
class AdDetailsAdBoostsView extends HookConsumerWidget {
  const AdDetailsAdBoostsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final boosts = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel.data.boosts,
      ),
    );
    final types = {for (final boost in boosts ?? const <AdBoost>[]) boost.type};

    final controller = useAnimationController(duration: const Duration(milliseconds: 3200));
    useEffect(
      () {
        if (types.isNotEmpty) controller.repeat();
        return null;
      },
      [types.isNotEmpty],
    );

    if (types.isEmpty) return const SizedBox.shrink();

    final ordered = AdBoostTypeEnum.values.where(types.contains).toList();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < ordered.length; i++)
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) => _BoostChip(
              type: ordered[i],
              t: (controller.value + i * 0.23) % 1.0,
            ),
          ),
      ],
    );
  }
}

class _BoostChip extends StatelessWidget {
  final AdBoostTypeEnum type;

  /// Position in the glow cycle, 0..1.
  final double t;

  const _BoostChip({
    required this.type,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (Color color, IconData icon, String label) = switch (type) {
      AdBoostTypeEnum.special => (scheme.tertiary, Icons.auto_awesome_rounded, context.localization.special),
      AdBoostTypeEnum.prioritized => (scheme.primary, Icons.trending_up_rounded, context.localization.prioritized),
      AdBoostTypeEnum.urgent => (const Color(0xFFE0475B), Icons.bolt_rounded, context.localization.urgent),
    };

    // Breathing halo
    final breathe = 0.5 - 0.5 * math.cos(t * math.pi * 2);
    // Sheen crosses during the first quarter of the cycle
    final sheen = (t / 0.25).clamp(0.0, 1.0);

    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color.withValues(alpha: 0.30)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.10 + 0.22 * breathe),
            blurRadius: 10 + 10 * breathe,
            spreadRadius: -2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      foregroundDecoration: sheen > 0 && sheen < 1
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment(-1.6 + 3.2 * sheen, -0.4),
                end: Alignment(-0.9 + 3.2 * sheen, 0.4),
                colors: [Colors.white.withValues(alpha: 0), Colors.white.withValues(alpha: 0.45), Colors.white.withValues(alpha: 0)],
              ),
            )
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: Color.lerp(color, scheme.onSurface, 0.25), fontWeight: FontWeight.w800, fontSize: 13, height: 1.2),
          ),
        ],
      ),
    );
  }
}
