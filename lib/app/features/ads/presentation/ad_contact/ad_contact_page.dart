import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
import 'ad_contact_content.dart';

class AdContactPage extends ConsumerWidget {
  final Ad ad;

  const AdContactPage({
    super.key,
    required this.ad,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppBasePage(
      appBar: AppBar(
        title: AppTextWidget(
          context.localization.message,
        ),
      ),
      content: AdContactContent(
        ad: ad,
      ),
      withHorizontalPadding: true,
    );
  }
}
