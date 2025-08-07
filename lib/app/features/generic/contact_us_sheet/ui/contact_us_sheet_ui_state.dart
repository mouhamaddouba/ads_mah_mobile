import 'package:ads_mah_mobile/app/features/settings/domain/entities/setting_social.dart';
import 'package:flutter/material.dart';

@immutable
class ContactUsSheetUiState {
  final List<SettingSocial> socials;

  const ContactUsSheetUiState({
    required this.socials,
  });

  ContactUsSheetUiState.defaultObj()
      : this(
          socials: [],
        );

  ContactUsSheetUiState copyWith({
    List<SettingSocial>? socials,
  }) =>
      ContactUsSheetUiState(
        socials: socials ?? this.socials,
      );
}
