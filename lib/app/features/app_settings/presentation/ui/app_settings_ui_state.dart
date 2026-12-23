import 'package:ads_mah_mobile/app/features/app_settings/presentation/view_models/tag_color_app_setting_view_model.dart';
import 'package:flutter/widgets.dart';

@immutable
class AppSettingsUiState {
  final List<TagColorAppSettingViewModel> tagColorSettingViewModels;

  final bool isCorrectAnswersShown;
  final bool isQuestionAndAnswersToolsShown;
  final bool isGuest;

  /// Account stats shown on the profile card (null while unknown)
  final bool isLoadingStats;
  final int? adsCount;
  final int? viewsCount;
  final int? favoritesCount;

  const AppSettingsUiState({
    required this.tagColorSettingViewModels,
    required this.isCorrectAnswersShown,
    required this.isQuestionAndAnswersToolsShown,
    required this.isGuest,
    this.isLoadingStats = false,
    this.adsCount,
    this.viewsCount,
    this.favoritesCount,
  });

  const AppSettingsUiState.defaultObj()
      : this(
          tagColorSettingViewModels: const [],
          isCorrectAnswersShown: false,
          isQuestionAndAnswersToolsShown: false,
          isGuest: false,
        );

  AppSettingsUiState copyWith({
    List<TagColorAppSettingViewModel>? tagColorSettingViewModels,
    bool? isCorrectAnswersShown,
    bool? isQuestionAndAnswersToolsShown,
    bool? isGuest,
    bool? isLoadingStats,
    int? adsCount,
    int? viewsCount,
    int? favoritesCount,
  }) =>
      AppSettingsUiState(
        tagColorSettingViewModels: tagColorSettingViewModels ?? this.tagColorSettingViewModels,
        isCorrectAnswersShown: isCorrectAnswersShown ?? this.isCorrectAnswersShown,
        isQuestionAndAnswersToolsShown: isQuestionAndAnswersToolsShown ?? this.isQuestionAndAnswersToolsShown,
        isGuest: isGuest ?? this.isGuest,
        isLoadingStats: isLoadingStats ?? this.isLoadingStats,
        adsCount: adsCount ?? this.adsCount,
        viewsCount: viewsCount ?? this.viewsCount,
        favoritesCount: favoritesCount ?? this.favoritesCount,
      );
}
