import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_alert_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/l10n/localizations/app_localizations.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import '../../providers/ads_service_provider.dart';
import 'providers/ad_boosts_state_provider.dart';
import 'widgets/ad_boost_card_widget.dart';

class AdBoostsPage extends ConsumerWidget {
  final int adId;

  const AdBoostsPage({
    super.key,
    required this.adId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final localizations = ref.watch(appLocalizationsProvider);
    final boostsList = ref.watch(adBoostModelsProvider);
    final selectedBoosts = ref.watch(selectedAdBoostsProvider);
    final isLoading = ref.watch(adBoostsLoadingProvider);

    double totalPrice = 0;
    for (var element in selectedBoosts) {
      totalPrice += element.priceValue;
    }

    return AppBasePage(
      appBar: _buildAppBar(context, localizations),
      backgroundColor: context.backgroundForSplashAndAuthPages,
      content: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: AppDimensions.marginOrPadding24),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: boostsList.length,
              separatorBuilder: (context, index) => const SizedBox(
                height: AppDimensions.marginOrPadding16,
              ),
              itemBuilder: (context, index) {
                final model = boostsList[index];
                final isSelected = selectedBoosts.contains(model);
                return AdBoostCardWidget(
                  model: model,
                  isSelected: isSelected,
                  onTap: () {
                    final currentSelected = ref.read(selectedAdBoostsProvider);
                    if (currentSelected.contains(model)) {
                      ref.read(selectedAdBoostsProvider.notifier).state = {...currentSelected}..remove(model);
                    } else {
                      ref.read(selectedAdBoostsProvider.notifier).state = {...currentSelected}..add(model);
                    }
                  },
                );
              },
            ),
            const SizedBox(height: AppDimensions.marginOrPadding80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppDimensions.marginOrPadding16),
        decoration: BoxDecoration(
          color: context.theme.scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: AppColors.black87.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppTextWidget(
                localizations.adBoostTotal(
                  totalPrice.toStringAsFixed(0).replaceAllMapped(
                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                        (Match m) => '${m[1]},',
                      ),
                ),
                fontWeight: FontWeight.bold,
                fontSize: 18.0,
              ),

              // Spacer
              const Spacer(),

              // Button
              Expanded(
                child: AppButtonWidget(
                  text: isLoading ? '' : localizations.adBoostBuy,
                  icon: isLoading
                      ? const AppProgressWidget(
                          color: AppColors.white01,
                          size: 24.0,
                        )
                      : null,
                  disabled: selectedBoosts.isEmpty || isLoading,
                  width: double.infinity,
                  onPressed: () async {
                    if (selectedBoosts.isEmpty || isLoading) return;
                    ref.read(adBoostsLoadingProvider.notifier).state = true;
                    final adsService = ref.read(adsServiceProvider);

                    bool allSuccess = true;
                    for (var boost in selectedBoosts) {
                      final result = await adsService.createAdBoost(
                        adId: adId,
                        type: boost.apiType,
                      );
                      result.fold(
                        (failure) {
                          allSuccess = false;
                          context.showAlertDialog<void>(
                            message: failure.message,
                            dialogTypeEnum: DialogTypeEnum.error,
                            onOk: () => context.pop(),
                          );
                        },
                        (success) {
                          if (!success) {
                            allSuccess = false;
                          }
                        },
                      );
                      if (!allSuccess) break;
                    }

                    ref.read(adBoostsLoadingProvider.notifier).state = false;

                    if (allSuccess && context.mounted) {
                      AppAlertUtils.showToast(
                        localizations.adBoostSuccess,
                        context,
                        isSuccess: true,
                      );
                      context.pop(); // go back
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(
    BuildContext context,
    AppLocalizations localizations,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: context.theme.iconTheme.color,
          ),
          onPressed: () {
            context.pop();
          },
        ),
        Expanded(
          child: AppTextWidget(
            localizations.boostYourClassifiedAd,
            fontWeight: FontWeight.bold,
            fontSize: 20.0,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(width: 48.0),
      ],
    );
  }
}
