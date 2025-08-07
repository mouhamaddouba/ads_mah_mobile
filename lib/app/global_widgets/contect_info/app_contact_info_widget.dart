import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/app_dimensions.dart';
import '../app_divider_widget.dart';
import 'app_contact_info_emails_widget.dart';
import 'app_contact_info_phone_numbers_widget.dart';
import 'app_contact_info_social_widget.dart';
import 'app_contact_info_support_link_widget.dart';
import 'app_contact_info_tax_id_widget.dart';
import 'app_contact_info_telegrams_widget.dart';
import 'app_contact_info_telephones_widget.dart';
import 'app_contact_info_web_widget.dart';
import 'app_contact_info_whatsapps_widget.dart';

class AppContactInfoWidget extends ConsumerWidget {
  final ContactInfo? contactInfo;

  const AppContactInfoWidget({
    super.key,
    required this.contactInfo,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (contactInfo == null) {
      return SizedBox.shrink();
    }

    final supportLinkIsEmpty = contactInfo?.supportLink.isEmpty ?? true;
    final taxIdIsEmpty = contactInfo?.taxId.isEmpty ?? true;
    final socialInfosEmpty = contactInfo?.socialInfos.isEmpty ?? true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Emails
        AppContactInfoEmailsWidget(
          contactInfo: contactInfo,
        ),

        // PhoneNumber
        AppContactInfoPhoneNumbersWidget(
          contactInfo: contactInfo,
        ),

        // Telephones
        AppContactInfoTelephonesWidget(
          contactInfo: contactInfo,
        ),

        // Whatsapps
        AppContactInfoWhatsappsWidget(
          contactInfo: contactInfo,
        ),

        // Telegrams
        AppContactInfoTelegramsWidget(
          contactInfo: contactInfo,
        ),

        // Website
        AppContactInfoWebWidget(
          contactInfo: contactInfo,
        ),

        // Space
        if (!socialInfosEmpty)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Social info
        AppContactInfoSocialWidget(
          contactInfo: contactInfo,
        ),

        // Space
        if (!supportLinkIsEmpty || !taxIdIsEmpty)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // SupportLink
        AppContactInfoSupportLinkWidget(
          contactInfo: contactInfo,
        ),

        // Space
        if (!supportLinkIsEmpty && !taxIdIsEmpty)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // TaxId
        AppContactInfoTaxIdWidget(
          contactInfo: contactInfo,
        ),
      ],
    );
  }
}
