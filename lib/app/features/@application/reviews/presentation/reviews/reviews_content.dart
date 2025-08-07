import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'widgets/views/reviews_list_view.dart';

class ReviewsContent extends ConsumerWidget {
  const ReviewsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return ReviewsListView();
  }
}
