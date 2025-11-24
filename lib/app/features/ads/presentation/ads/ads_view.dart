import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/ad_status_enum.dart';
import '../../domain/entities/ad.dart';
import 'ads_content.dart';
import 'providers/ads_controller_provider.dart';

class AdsView extends ConsumerStatefulWidget {
  final bool isVertical;
  final bool isWithBoostsTags;
  final bool isWithFavorite;
  final String? title;
  final bool isWithGoToSearch;
  final int? categoryId;
  final AdStatusEnum? status;
  final List<Ad>? ads;

  const AdsView({
    super.key,
    this.isVertical = false,
    this.isWithBoostsTags = true,
    this.isWithFavorite = true,
    this.isWithGoToSearch = true,
    this.title,
    this.categoryId,
    this.status = AdStatusEnum.published,
    this.ads,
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
        final controller = ref.read(
          adsControllerProvider.notifier,
        );

        await controller.afterViewReady(
          isVertical: widget.isVertical,
          isWithBoostsTags: widget.isWithBoostsTags,
          isWithFavorite: widget.isWithFavorite,
          isWithGoToSearch: widget.isWithGoToSearch,
          title: widget.title,
          categoryId: widget.categoryId,
          status: widget.status,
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
    return AdsContent();
  }
}