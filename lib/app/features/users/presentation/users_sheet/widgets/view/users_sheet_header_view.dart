import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UsersSheetHeaderView extends ConsumerWidget {
  final String? title;

  const UsersSheetHeaderView({
    super.key,
    this.title,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppTextWidget(
      title ?? context.localization.theUsers,
      textAlign: TextAlign.start,
      fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
      textColor: context.theme.textTheme.headlineSmall!.color,
      fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
    );
  }
}
