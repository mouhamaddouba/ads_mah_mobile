import 'dart:convert';

import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/settings/domain/use_cases/settings_general_use_case.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_general_use_case_provider.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/settings_about_app_section_enum.dart';
import '../../domain/entities/setting_about_app.dart';
import '../../domain/entities/setting_general.dart';

class SettingsService {
  final Ref ref;

  SettingsService({
    required this.ref,
  });

  Future<void> prepareGeneral({
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      Failure failure,
    ) onFailure,
  }) async {
    final useCase = ref.read(
      settingsGeneralUseCaseProvider,
    );

    final result = await useCase.call(
      Params(),
    );

    await result.fold(
      (Failure failure) {
        onFailure(
          failure,
        );
      },
      (DataState<SettingGeneral> dataState) async {
        final generalSetting = dataState.data;

        await save(
          generalSetting,
        );
      },
    );
  }

  Future<void> save(
    SettingGeneral generalSetting,
  ) async {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final jsonData = generalSetting.toJson();

    final jsonString = jsonEncode(
      jsonData,
    );

    await appStorage.write<String>(
      key: AppStorageKeys.settingsGeneral,
      value: jsonString,
    );
  }

  Future<void> saveAboutApp({
    required SettingAboutApp aboutApp,
  }) async {
    final appStorage = ref.read(
      appStorageProvider,
    );

    await appStorage.write<Map<String, dynamic>>(
      key: AppStorageKeys.settingsAboutApp,
      value: aboutApp.toJson(),
    );
  }

  SettingGeneral get general {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final jsonString = appStorage.read<String?>(
      key: AppStorageKeys.settingsGeneral,
      defaultValue: null,
    );

    if (jsonString == null) {
      return SettingGeneral.defaultObj();
    }

    final jsonData = jsonDecode(
      jsonString,
    );

    return SettingGeneral.fromJson(
      jsonData,
    );
  }

  Future<SettingAboutApp?> get aboutApp async {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final savedData = appStorage.read<Map<String, dynamic>?>(
      key: AppStorageKeys.settingsAboutApp,
      defaultValue: null,
    );

    if (savedData != null) {
      return SettingAboutApp.fromJson(
        savedData,
      );
    }

    final aboutAppResult = await _getAboutAppFromRemote();
    aboutAppResult.fold(
      (
        Failure failure,
      ) {
        return null;
      },
      (
        SettingAboutApp settingAboutApp,
      ) {
        saveAboutApp(
          aboutApp: settingAboutApp,
        );

        return settingAboutApp;
      },
    );

    return null;
  }

  Future<SettingAboutApp?> get aboutAppFromRemote async {
    final aboutAppResult = await _getAboutAppFromRemote();
    aboutAppResult.fold(
      (
        Failure failure,
      ) {
        return null;
      },
      (
        SettingAboutApp settingAboutApp,
      ) {
        saveAboutApp(
          aboutApp: settingAboutApp,
        );

        return settingAboutApp;
      },
    );

    return null;
  }

  Future<Either<Failure, SettingAboutApp>> _getAboutAppFromRemote() async {
    late final Either<Failure, SettingAboutApp> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    SettingAboutApp settingsAboutApp = SettingAboutApp.defaultObj();
    bool isAnySectionFailed = false;

    await Future.wait(
      [
        for (final settingsAboutAppSection in SettingsAboutAppSectionEnum.values)
          () async {
            await graphQLService.query(
              customPath: '${AppUrls.serverUrl}/api',
              document: '''query fetchPageText {
                        settings(
                            settingKey: "${settingsAboutAppSection.key}",
                        ) {
                            settingValue
                        }
                    }''',
              onSuccess: (
                Map<String, dynamic> result,
              ) async {
                final settingsList = (result['settings'] as List?)?.cast<Map<String, dynamic>?>();
                final settings = settingsList?.first;
                final settingValue = settings?['settingValue'] as String?;

                settingsAboutApp = settingsAboutApp.copyWith(
                  aboutUsText: settingsAboutAppSection == SettingsAboutAppSectionEnum.aboutUsText
                      ? settingValue
                      : settingsAboutApp.aboutUsText,
                  termsConditionsText:
                      settingsAboutAppSection == SettingsAboutAppSectionEnum.termsConditionsText
                          ? settingValue
                          : settingsAboutApp.termsConditionsText,
                  privacyPolicyText:
                      settingsAboutAppSection == SettingsAboutAppSectionEnum.privacyPolicyText
                          ? settingValue
                          : settingsAboutApp.privacyPolicyText,
                );
              },
              onFailure: (
                String message,
              ) async {
                isAnySectionFailed = true;
              },
            );
          }(),
      ],
    );

    if (isAnySectionFailed) {
      eitherResult = Left(
        Failure(),
      );
    } else {
      eitherResult = Right(
        settingsAboutApp,
      );
    }

    return eitherResult;
  }

  Future<List<String>> get vendorStatuses async => (general)
      .statuses
      .values
      .where(
        (element) => element.isForVendor == true,
      )
      .map(
        (element) => element.key,
      )
      .toList();
}