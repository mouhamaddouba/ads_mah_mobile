import 'dart:convert';

import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../ads/providers/ads_service_provider.dart';
import '../../auth/providers/auth_service_provider.dart';
import 'ui/app_settings_ui_state.dart';
import 'view_models/tag_color_app_setting_view_model.dart';

class AppSettingsController extends Notifier<AppSettingsUiState> {
  @override
  AppSettingsUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  AppSettingsUiState _onInit() => const AppSettingsUiState.defaultObj().copyWith(
        isGuest: ref.read(authServiceProvider).isGuest,
      );

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void prepareInitialData() async {
    // final tagColorSettingViewModels = _prepareTagsColorsViewModels();
    final isCorrectAnswersShown = _prepareIsCorrectAnswersShown();
    final isQuestionAndAnswersToolsShown = _prepareIsQuestionAndAnswersToolsShown();

    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    state = state.copyWith(
      tagColorSettingViewModels: [],
      isCorrectAnswersShown: isCorrectAnswersShown,
      isQuestionAndAnswersToolsShown: isQuestionAndAnswersToolsShown,
      isGuest: isGuest,
    );

    if (!isGuest) {
      await _loadStats();
    }
  }

  /// Ads, views and saved counts of the signed in user, for the profile card.
  Future<void> _loadStats() async {
    final authService = ref.read(
      authServiceProvider,
    );
    final user = await authService.user;
    final userId = user?.id;
    if (userId == null) {
      return;
    }

    state = state.copyWith(
      isLoadingStats: true,
    );

    final adsService = ref.read(
      adsServiceProvider,
    );

    final results = await Future.wait(
      [
        adsService.getAll(
          userIdParameterValue: userId,
        ),
        adsService.getAllFavorited(
          userId: userId,
        ),
      ],
    );

    final myAds = results[0].fold((_) => null, (ads) => ads);
    final favorited = results[1].fold((_) => null, (ads) => ads);

    state = state.copyWith(
      isLoadingStats: false,
      adsCount: myAds?.length,
      viewsCount: myAds?.fold<int>(0, (sum, ad) => sum + (ad.views ?? 0)),
      favoritesCount: favorited?.length,
    );
  }

  Future<void> changeTagColor({
    required Color? color,
    required String prefix,
  }) async {
    if (color == null) {
      return;
    }

    final viewModels = [
      ...state.tagColorSettingViewModels,
    ];

    final index = viewModels.indexWhere(
      (element) => element.data.prefix == prefix,
    );

    if (index == -1) {
      return;
    }

    final viewModel = viewModels[index];

    viewModels[index] = TagColorAppSettingViewModel(
      data: viewModel.data.copyWith(
        color: color.colorToHex(),
      ),
    );

    state = state.copyWith(
      tagColorSettingViewModels: viewModels,
    );

    final appStorage = ref.read(
      appStorageProvider,
    );

    final tagColorSettingItems = state.tagColorSettingViewModels
        .map(
          (element) => element.data.toJson(),
        )
        .toList();

    await appStorage.write(
      key: AppStorageKeys.tagsColors,
      value: jsonEncode(
        tagColorSettingItems,
      ),
    );
  }

  Future<void> isFullScreenEnabledCorrectAnswersShownValue({
    required bool value,
  }) async {
    if (value == state.isCorrectAnswersShown) {
      return;
    }

    final appStorage = ref.read(
      appStorageProvider,
    );

    await appStorage.write(
      key: AppStorageKeys.isCorrectAnswersShown,
      value: value,
    );

    state = state.copyWith(
      isCorrectAnswersShown: value,
    );
  }

  Future<void> isFullScreenEnabledQuestionAndAnswersToolsShownValue({
    required bool value,
  }) async {
    if (value == state.isQuestionAndAnswersToolsShown) {
      return;
    }

    final appStorage = ref.read(
      appStorageProvider,
    );

    await appStorage.write(
      key: AppStorageKeys.isQuestionAndAnswersToolsShown,
      value: value,
    );

    state = state.copyWith(
      isQuestionAndAnswersToolsShown: value,
    );
  }

  Future<void> logout({
    required void Function() onSuccess,
    required void Function(
      String message,
    ) onFailure,
  }) async {
    ref.showLoading();

    final authService = ref.read(
      authServiceProvider,
    );

    await authService.logout(
      onSuccess: onSuccess,
      onFailure: onFailure,
    );

    ref.hideLoading();
  }

  ///endregion Events

  ///region Private functions

  bool _prepareIsCorrectAnswersShown() {
    final appStorage = ref.read(
      appStorageProvider,
    );

    return appStorage.read(
      key: AppStorageKeys.isCorrectAnswersShown,
      defaultValue: false,
    );
  }

  bool _prepareIsQuestionAndAnswersToolsShown() {
    final appStorage = ref.read(
      appStorageProvider,
    );

    return appStorage.read(
      key: AppStorageKeys.isQuestionAndAnswersToolsShown,
      defaultValue: false,
    );
  }

  ///endregion Private functions
}