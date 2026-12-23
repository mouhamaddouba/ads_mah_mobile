import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';
import '../../values/ad_details_texts.dart';
import 'ad_details_section_title_view.dart';

/// Description on a paper card. Long texts fold to a few lines and unfold smoothly.
class AdDetailsAdDescriptionView extends HookConsumerWidget {
  static const _foldedLines = 5;

  const AdDetailsAdDescriptionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AdDetailsTexts.of(context);
    final description = ref.watch(
          adDetailsControllerProvider.select(
            (value) => value.viewModel.data.description,
          ),
        ) ??
        '';
    final expanded = useState(false);

    if (description.trim().isEmpty) return const SizedBox.shrink();

    final style = TextStyle(fontSize: 15.5, height: 1.75, color: scheme.onSurface.withValues(alpha: 0.86));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdDetailsSectionTitleView(
          title: context.localization.description,
          icon: Icons.notes_rounded,
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final painter = TextPainter(
                text: TextSpan(text: description, style: style.copyWith(fontFamily: DefaultTextStyle.of(context).style.fontFamily)),
                textDirection: Directionality.of(context),
                maxLines: _foldedLines,
              )..layout(maxWidth: constraints.maxWidth);
              final foldable = painter.didExceedMaxLines;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedSize(
                    duration: AppMotion.slow,
                    curve: AppMotion.emphasized,
                    alignment: Alignment.topCenter,
                    child: ShaderMask(
                      blendMode: BlendMode.dstIn,
                      shaderCallback: (rect) => LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black, foldable && !expanded.value ? Colors.transparent : Colors.black],
                        stops: const [0.6, 1],
                      ).createShader(rect),
                      child: Text(
                        description,
                        style: style,
                        maxLines: foldable && !expanded.value ? _foldedLines : null,
                        overflow: TextOverflow.clip,
                      ),
                    ),
                  ),
                  if (foldable)
                    AppPressable(
                      onTap: () => expanded.value = !expanded.value,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              expanded.value ? texts.readLess : texts.readMore,
                              style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w800, fontSize: 14),
                            ),
                            AnimatedRotation(
                              turns: expanded.value ? 0.5 : 0,
                              duration: AppMotion.medium,
                              curve: AppMotion.emphasized,
                              child: Icon(Icons.keyboard_arrow_down_rounded, color: scheme.primary, size: 20),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
