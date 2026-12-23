import 'package:ads_mah_mobile/app/global_widgets/app_generative_cover_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';

/// Category crumb (in the category's own colors) above the ad title.
class AdDetailsAdTitleView extends ConsumerWidget {
  const AdDetailsAdTitleView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final ad = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel.data,
      ),
    );

    final title = ad.title ?? '';
    final category = ad.category;
    final look = AppCategoryLook.forTitle(category?.parent?.title ?? category?.title, fallbackId: category?.id);
    final crumb = [
      if ((category?.parent?.title ?? '').isNotEmpty) category!.parent!.title!,
      if ((category?.title ?? '').isNotEmpty) category!.title!,
    ].join('  ·  ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (crumb.isNotEmpty)
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 12, 4),
            decoration: BoxDecoration(
              color: look.to.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [look.from, look.to]),
                  ),
                  child: Icon(look.icon, size: 13, color: Colors.white),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    crumb,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color.lerp(look.to, scheme.onSurface, 0.35),
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            height: 1.35,
            color: scheme.onSurface,
          ),
        ),
      ],
    );
  }
}
