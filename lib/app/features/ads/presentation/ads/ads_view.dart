import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_status_enum.dart';
import '../../core/values/enums/ad_widget_variation_enum.dart';
import '../../core/values/enums/ads_sort_type_enum.dart';
import '../../domain/entities/ad.dart';
import 'ads_content.dart';
import 'providers/ads_controller_provider.dart';

class AdsView extends ConsumerStatefulWidget {
  final AdWidgetVariationEnum widgetVariation;
  final bool isWithAdTitleSearch;
  final bool isWithSort;
  final List<AdsSortTypeEnum> allowedSortTypes;
  final int? adsCount;
  final bool isWithAutomaticAdsCount;
  final bool isTitleBeforeAds;
  final bool isWithFilter;
  final List<String>? activeFilters;
  final bool isWithCategoryTitleFilter;
  final bool isWithLocationFilter;
  final bool isWithBoostsTags;
  final bool isWithFavorite;
  final String? title;
  final bool isWithGoToSearch;
  final bool isShowOnlyFavorited;
  final int? categoryId;
  final AdStatusEnum? status;
  final List<Ad>? ads;
  final void Function(
    int adId,
    bool newIsFavorited,
  )? onAdFavoriteToggled;

  const AdsView({
    super.key,
    this.widgetVariation = AdWidgetVariationEnum.horizontal,
    this.isWithAdTitleSearch = false,
    this.isWithSort = false,
    this.allowedSortTypes = AdsSortTypeEnum.values,
    this.adsCount,
    this.isWithAutomaticAdsCount = false,
    this.isTitleBeforeAds = false,
    this.isWithFilter = false,
    this.activeFilters,
    this.isWithCategoryTitleFilter = false,
    this.isWithLocationFilter = false,
    this.isWithBoostsTags = true,
    this.isWithFavorite = true,
    this.isWithGoToSearch = true,
    this.isShowOnlyFavorited = false,
    this.title,
    this.categoryId,
    this.status = AdStatusEnum.published,
    this.ads,
    this.onAdFavoriteToggled,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdsViewState();
}

class _AdsViewState extends ConsumerState<AdsView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        // final ads = ref.read(
        //   adsAdsProvider,
        // );

        final controller = ref.read(
          adsControllerProvider.notifier,
        );

        await controller.afterViewReady(
          widgetVariation: widget.widgetVariation,
          isWithAdTitleSearch: widget.isWithAdTitleSearch,
          isWithSort: widget.isWithSort,
          allowedSortTypes: widget.allowedSortTypes,
          adsCount: widget.adsCount,
          isWithAutomaticAdsCount: widget.isWithAutomaticAdsCount,
          isTitleBeforeAds: widget.isTitleBeforeAds,
          isWithFilter: widget.isWithFilter,
          activeFilters: widget.activeFilters,
          isWithCategoryTitleFilter: widget.isWithCategoryTitleFilter,
          isWithLocationFilter: widget.isWithLocationFilter,
          isWithBoostsTags: widget.isWithBoostsTags,
          isWithFavorite: widget.isWithFavorite,
          isWithGoToSearch: widget.isWithGoToSearch,
          isShowOnlyFavorited: widget.isShowOnlyFavorited,
          title: widget.title,
          categoryId: widget.categoryId,
          status: widget.status,
          onAdFavoriteToggled: widget.onAdFavoriteToggled,
          ads: widget.ads,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                context.pop();
              },
            );
          },
          onSuccess: (
            String message,
          ) async {},
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    // ref.listen<List<Ad>?>(
    //   adsAdsProvider,
    //   (
    //     List<Ad>? previous,
    //     List<Ad>? next,
    //   ) {
    //     if (previous == next) {
    //       return;
    //     }
    //
    //     AppFunctionUtils.delay(
    //       callback: () {
    //         final controller = ref.read(
    //           adsControllerProvider.notifier,
    //         );
    //         controller.updateAds(
    //           ads: next,
    //           onSuccess: (
    //             String message,
    //           ) async {},
    //         );
    //       },
    //     );
    //   },
    // );

    return const AdsContent();
  }
}