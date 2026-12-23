import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_rolling_number.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_search_controller_provider.dart';
import '../../values/search_texts.dart';
import '../ads_search_pill_widget.dart';

/// Pinned header of the search tab: a large title whose results count rolls like an odometer
/// when the results change, and the search pill under it.
class AdsSearchAppBarView extends HookConsumerWidget {
  const AdsSearchAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = SearchTexts.of(context);
    final canPop = ModalRoute.of(context)?.canPop ?? false;

    final selectedTitleFilter = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsFilterData.selectedTitleFilter,
      ),
    );
    final total = ref.watch(adsSearchControllerProvider.select((value) => value.adsTotalCount));
    final isLoading = ref.watch(adsSearchControllerProvider.select((value) => value.isLoadingFilteredAds));

    final textEditingController = useTextEditingController(
      text: selectedTitleFilter ?? '',
    );

    useEffect(
      () {
        if (selectedTitleFilter != textEditingController.text) {
          textEditingController.text = selectedTitleFilter ?? '';
        }
        return null;
      },
      [selectedTitleFilter],
    );

    void search(String text) {
      final controller = ref.read(
        adsSearchControllerProvider.notifier,
      );
      controller.updateAdsFilterData(
        data: ref.read(adsSearchControllerProvider).adsFilterData.copyWith(
          selectedTitleFilter: text.trim(),
        ),
      );
      controller.getAllFilteredAds(
        onSuccess: (String message) async {},
        onFailure: (String message, DialogTypeEnum dialogTypeEnum) async {},
      );
    }

    final muted = TextStyle(fontSize: 13, height: 1.4, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.5));

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (canPop) ...[
                const AppBackWidget(),
                const SizedBox(width: 4),
              ],
              Expanded(
                child: Text(
                  texts.search,
                  style: TextStyle(fontSize: 28, height: 1.25, fontWeight: FontWeight.w800, color: scheme.onSurface),
                ),
              ),
              AnimatedSwitcher(
                duration: AppMotion.medium,
                switchInCurve: AppMotion.emphasizedDecelerate,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(begin: const Offset(0, 0.35), end: Offset.zero).animate(animation),
                    child: child,
                  ),
                ),
                child: isLoading
                    ? Text(texts.searching, key: const ValueKey('loading'), style: muted)
                    : total < 0
                        ? const SizedBox.shrink(key: ValueKey('none'))
                        : Row(
                            key: const ValueKey('count'),
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppRollingNumber(
                                value: total,
                                style: muted.copyWith(fontWeight: FontWeight.w800, color: scheme.primary),
                              ),
                              Text(' ${texts.results}', style: muted),
                            ],
                          ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AdsSearchPillWidget(
            controller: textEditingController,
            hintText: texts.searchHint,
            onSubmitted: search,
            onClear: () {
              textEditingController.clear();
              search('');
            },
          ),
        ],
      ),
    );
  }
}
