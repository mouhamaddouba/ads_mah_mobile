import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

class AdAddressWidget extends StatelessWidget {
  final String? address;

  const AdAddressWidget({
    super.key,
    required this.address,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppTextWidget(
      address ?? '',
      maxLines: 2,
      textColor: AppColors.gray10,
    );
  }
}
