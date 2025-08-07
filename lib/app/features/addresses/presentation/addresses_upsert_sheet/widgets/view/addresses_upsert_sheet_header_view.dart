import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AddressesUpsertSheetHeaderView extends ConsumerWidget {
  const AddressesUpsertSheetHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppTextWidget(
      context.localization.addressInfo,
      textAlign: TextAlign.start,
      fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
      textColor: context.theme.textTheme.headlineSmall!.color,
      fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
    );
  }
}
