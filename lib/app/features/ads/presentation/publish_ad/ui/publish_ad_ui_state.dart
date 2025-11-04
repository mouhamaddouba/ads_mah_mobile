import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_step_enum.dart';
import 'package:flutter/material.dart';

import '../../../domain/entities/ad.dart';

@immutable
class PublishAdUiState {
  final PublishAdStepEnum step;
  final Ad ad;
  final List<Category> categories;
  final bool isLoadingCategories;

  bool get isDoingOperation => isLoadingCategories;

  const PublishAdUiState({
    required this.step,
    required this.ad,
    required this.categories,
    required this.isLoadingCategories,
  });

  PublishAdUiState.defaultObj()
      : this(
          step: PublishAdStepEnum.values.first,
          ad: Ad.defaultObj(),
          categories: [],
          isLoadingCategories: false,
        );

  PublishAdUiState copyWith({
    PublishAdStepEnum? step,
    Ad? ad,
    List<Category>? categories,
    bool? isLoadingCategories,
  }) =>
      PublishAdUiState(
        step: step ?? this.step,
        ad: ad ?? this.ad,
        categories: categories ?? this.categories,
        isLoadingCategories: isLoadingCategories ?? this.isLoadingCategories,
      );
}