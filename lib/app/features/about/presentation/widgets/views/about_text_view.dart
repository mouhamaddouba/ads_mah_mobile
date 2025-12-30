import 'package:ads_mah_mobile/app/features/about/presentation/providers/about_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AboutTextView extends ConsumerWidget {
  const AboutTextView({
    super.key,
  });

  @override
  Widget build(BuildContext context,
      WidgetRef ref,) {
    final content = ref.watch(
      aboutControllerProvider.select(
            (value) => value.content,
      ),
    );

    return AppTextWidget(
      content,
    );
  }
}