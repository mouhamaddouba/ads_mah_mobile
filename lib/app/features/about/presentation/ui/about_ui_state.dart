import 'package:ads_mah_mobile/app/features/settings/core/values/enums/settings_about_app_section_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

@immutable
class AboutUiState {
  final bool isLoading;
  final String content;
  final SettingsAboutAppSectionEnum type;

  const AboutUiState({
    required this.isLoading,
    required this.content,
    required this.type,
  });

  AboutUiState.defaultObj()
      : this(
          isLoading: true,
          content: '',
          type: SettingsAboutAppSectionEnum.values.first,
        );

  AboutUiState copyWith({
    bool? isLoading,
    String? content,
    SettingsAboutAppSectionEnum? type,
  }) =>
      AboutUiState(
        isLoading: isLoading ?? this.isLoading,
        content: content ?? this.content,
        type: type ?? this.type,
      );
}