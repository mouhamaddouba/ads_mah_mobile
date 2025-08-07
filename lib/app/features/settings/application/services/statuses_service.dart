import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/entities/setting_statuses_value.dart';
import '../../providers/settings_service_provider.dart';

class StatusesService {
  final Ref ref;

  StatusesService({
    required this.ref,
  });

  List<StatusKeyName> get finishStatuses {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final finishStatuses = settingsService.general.statuses.finishStatuses;

    return _statusesNamesAndKeys(
      statuses: finishStatuses,
    );
  }

  List<StatusKeyName> get deliveryBoyStatuses {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final deliveryBoyStatuses = settingsService.general.statuses.deliveryBoyStatuses;

    return _statusesNamesAndKeys(
      statuses: deliveryBoyStatuses,
    );
  }

  List<StatusKeyName> get vendorStatuses {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final vendorStatuses = settingsService.general.statuses.vendorStatuses;

    return _statusesNamesAndKeys(
      statuses: vendorStatuses,
    );
  }

  List<StatusKeyName> get forAdminStatuses {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final forAdminStatuses = settingsService.general.statuses.forAdminStatuses;

    return _statusesNamesAndKeys(
      statuses: forAdminStatuses,
    );
  }

  List<StatusKeyName> get forDeliveryBoyFilters {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final forDeliveryBoyFilters = settingsService.general.statuses.forDeliveryBoyFilters;

    return _statusesNamesAndKeys(
      statuses: forDeliveryBoyFilters,
    );
  }

  List<StatusKeyName> get forVendorFilters {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final forVendorFilters = settingsService.general.statuses.forVendorFilters;

    return _statusesNamesAndKeys(
      statuses: forVendorFilters,
    );
  }

  List<StatusKeyName> get forClientFilters {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final forClientFilters = settingsService.general.statuses.forClientFilters;

    return _statusesNamesAndKeys(
      statuses: forClientFilters,
    );
  }

  List<StatusKeyName> get canDeleteStatuses {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final canDeleteStatuses = settingsService.general.statuses.canDeleteStatuses;

    return _statusesNamesAndKeys(
      statuses: canDeleteStatuses,
    );
  }

  List<StatusKeyName> get forTrackingStatuses {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final forTrackingStatuses = settingsService.general.statuses.forTrackingStatuses;

    return _statusesNamesAndKeys(
      statuses: forTrackingStatuses,
    );
  }

  List<SettingStatusesValue> getAllStatuses({
    required String orderType,
  }) {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final statuses = settingsService.general.statuses.values;

    // statuses.sort(
    //   (a, b) => a.displayOrder.compareTo(
    //     b.displayOrder,
    //   ),
    // );

    return statuses
        .map(
          (element) => SettingStatusesValue(
            key: element.key,
            icon: element.icon,
            isForAdmin: element.isForAdmin,
            isForFinish: element.isForFinish,
            isForDeliveryBoy: element.isForDeliveryBoy,
            isForVendor: element.isForVendor,
            isForDeliveryBoyFilters: element.isForDeliveryBoyFilters,
            isForVendorFilters: element.isForVendorFilters,
            isForClientFilters: element.isForClientFilters,
            canDelete: element.canDelete,
            isForTracking: element.isForTracking,
            name: element.name,
            description: element.description,
            displayOrder: element.displayOrder,
            supportedTypes: element.supportedTypes,
          ),
        )
        .toList();
  }

  List<StatusKeyName> _statusesNamesAndKeys({
    required List<SettingStatusesValue> statuses,
  }) {
    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final locale = appLocalization.getLocaleKey();

    final keysNames = statuses
        .map(
          (element) => StatusKeyName(
            key: element.key,
            name: element.name[locale]!,
          ),
        )
        .toList();

    return keysNames;
  }

  String getStatusName({
    required String key,
  }) {
    final settingsService = ref.read(
      settingsServiceProvider,
    );
    final statuses = settingsService.general.statuses.values;
    final status = statuses.firstWhereOrNull(
      (element) => element.key == key,
    );

    final appLocalization = ref.read(
      appLocalizationProvider,
    );
    final locale = appLocalization.getLocaleKey();

    final name = status?.name[locale];

    return name ?? '';
  }
}

class StatusKeyName {
  final String key;
  final String name;

  StatusKeyName({
    required this.key,
    required this.name,
  });
}
