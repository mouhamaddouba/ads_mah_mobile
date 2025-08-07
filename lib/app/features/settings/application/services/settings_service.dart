import 'dart:convert';

import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/features/settings/domain/use_cases/settings_general_use_case.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_general_use_case_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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
