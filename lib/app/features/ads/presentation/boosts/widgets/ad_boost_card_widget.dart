import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import '../models/ad_boost_model.dart';

class AdBoostCardWidget extends StatelessWidget {
  final AdBoostModel model;
  final bool isSelected;
  final VoidCallback onTap;

  const AdBoostCardWidget({
    super.key,
    required this.model,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppRippleWidget(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
            decoration: BoxDecoration(
              color: context.theme.cardColor,
              borderRadius: BorderRadius.circular(AppDimensions.radius12),
              border: Border.all(
                color: isSelected ? context.theme.colorScheme.primary : AppColors.transparent,
                width: AppDimensions.borderWidth,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black87.withOpacity(0.05),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // SVG Icon
                SvgPicture.asset(
                  model.svgPath,
                  width: 80.0,
                  height: 80.0,
                ),
                const SizedBox(height: AppDimensions.marginOrPadding16),

                // Title
                AppTextWidget(
                  model.title,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.marginOrPadding08),

                // Description
                AppTextWidget(
                  '',
                  textAlign: TextAlign.center,
                  children: _buildDescriptionWithBold(model.description),
                ),
                const SizedBox(height: AppDimensions.marginOrPadding16),

                // Bottom Row (Price & Checkbox)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding12,
                    vertical: AppDimensions.marginOrPadding08,
                  ),
                  decoration: BoxDecoration(
                    color: context.theme.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(AppDimensions.radius08),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          // Checkbox equivalent
                          Container(
                            width: 20.0,
                            height: 20.0,
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.green05 : AppColors.transparent,
                              border: Border.all(
                                color: isSelected ? AppColors.green05 : AppColors.gray01,
                              ),
                              borderRadius: BorderRadius.circular(AppDimensions.radius04),
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check,
                                    size: 16.0,
                                    color: AppColors.white01,
                                  )
                                : null,
                          ),
                          const SizedBox(width: AppDimensions.marginOrPadding08),
                          AppTextWidget(
                            model.durationText,
                            textColor: AppColors.gray09,
                            fontSize: 12.0,
                          ),
                        ],
                      ),
                      AppTextWidget(
                        model.priceText,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Badge
          if (model.badgeText != null)
            Positioned(
              top: -12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.marginOrPadding12,
                  vertical: AppDimensions.marginOrPadding02,
                ),
                decoration: BoxDecoration(
                  color: AppColors.black01,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radius12,
                  ),
                ),
                child: AppTextWidget(
                  model.badgeText!,
                  textColor: AppColors.white01,
                  fontSize: 10.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

List<AppTextWidget> _buildDescriptionWithBold(
  String text,
) {
  final parts = text.split(
    '**',
  );

  final children = <AppTextWidget>[];

  for (int i = 0; i < parts.length; i++) {
    if (parts[i].isEmpty) continue;
    final isBold = i % 2 == 1;
    children.add(
      AppTextWidget(
        parts[i],
        fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
        textColor: isBold ? AppColors.black87 : AppColors.gray09,
        fontSize: 12.0,
      ),
    );
  }

  return children;
}
