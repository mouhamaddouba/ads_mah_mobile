import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_html_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AboutHtmlView extends ConsumerWidget {
  const AboutHtmlView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final settingsService = ref.read(
      settingsServiceProvider,
    );

    final localeName = ref.read(
      localeNameProvider,
    );

    return AppHtmlWidget(
      html: settingsService.general.aboutApp[localeName] ?? '',
    );
  }
}
