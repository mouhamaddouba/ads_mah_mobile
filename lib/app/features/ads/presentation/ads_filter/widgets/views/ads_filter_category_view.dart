import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../ads_filter_category_widget.dart';
import '../ads_filter_header_widget.dart';

class AdsFilterCategoryView extends ConsumerWidget {
  const AdsFilterCategoryView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdsFilterHeaderWidget(
          title: context.localization.category,
          icon: Icons.category_outlined,
        ),
        const SizedBox(height: 12),
        const AdsFilterCategoryWidget(
          isRoot: true,
        ),
      ],
    );
  }
}
