import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_view_model_provider.dart';
import 'ad_stat_widget.dart';

class ManageAdStatsWidget extends ConsumerWidget {
  const ManageAdStatsWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.read(
      adWidgetViewModelProvider,
    );

    final views = viewModel.data.views ?? 0;
    final favorites = viewModel.data.favoritesCount ?? 0;
    final messages = 0;

    return Row(
      children: [
        // Views
        Expanded(
          child: AdStatWidget(
            icon: Icons.visibility_outlined,
            value: views,
          ),
        ),

        // Favorites
        Expanded(
          child: AdStatWidget(
            icon: Icons.favorite_outline,
            value: favorites,
          ),
        ),

        // Messages
        Expanded(
          child: AdStatWidget(
            icon: Icons.chat_outlined,
            value: messages,
          ),
        ),
      ],
    );
  }
}