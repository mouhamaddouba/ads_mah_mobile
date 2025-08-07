import 'package:ads_mah_mobile/app/features/settings/domain/entities/setting_app_urls.dart';
import 'package:flutter/material.dart';

@immutable
class ShareSheetUiState {
  final SettingAppUrls? appUrls;

  const ShareSheetUiState({
    required this.appUrls,
  });

  const ShareSheetUiState.defaultObj()
      : this(
          appUrls: null,
        );

  ShareSheetUiState copyWith({
    SettingAppUrls? appUrls,
  }) =>
      ShareSheetUiState(
        appUrls: appUrls ?? this.appUrls,
      );
}
