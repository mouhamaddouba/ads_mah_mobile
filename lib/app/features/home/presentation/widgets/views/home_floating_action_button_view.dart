import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomeFloatingActionButtonView extends ConsumerWidget {
  const HomeFloatingActionButtonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return FloatingActionButton(
      onPressed: () async {},
      child: AppIconWidget(
        iconData: Icons.add,
        color: context.theme.floatingActionButtonTheme.foregroundColor,
      ),
    );
  }
}
