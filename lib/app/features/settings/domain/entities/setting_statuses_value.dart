class SettingStatusesValue {
  final String key;
  final String icon;
  final bool isForAdmin;
  final bool isForFinish;
  final bool isForDeliveryBoy;
  final bool isForVendor;
  final bool isForDeliveryBoyFilters;
  final bool isForVendorFilters;
  final bool isForClientFilters;
  final bool canDelete;
  final bool isForTracking;
  final Map<String, String> name;
  final Map<String, String> description;
  final int displayOrder;
  final List<String> supportedTypes;

  SettingStatusesValue({
    required this.key,
    required this.icon,
    required this.isForAdmin,
    required this.isForFinish,
    required this.isForDeliveryBoy,
    required this.isForVendor,
    required this.isForDeliveryBoyFilters,
    required this.isForVendorFilters,
    required this.isForClientFilters,
    required this.canDelete,
    required this.isForTracking,
    required this.name,
    required this.description,
    required this.displayOrder,
    required this.supportedTypes,
  });

  factory SettingStatusesValue.defaultObj() => SettingStatusesValue(
        key: '',
        icon: '',
        isForAdmin: false,
        isForFinish: false,
        isForDeliveryBoy: false,
        isForVendor: false,
        isForDeliveryBoyFilters: false,
        isForVendorFilters: false,
        isForClientFilters: false,
        canDelete: false,
        isForTracking: false,
        name: {},
        description: {},
        displayOrder: 0,
        supportedTypes: [],
      );

  factory SettingStatusesValue.fromJson(
    Map<String, dynamic> json,
  ) {
    return SettingStatusesValue(
      key: json['key'],
      icon: json['icon'],
      isForAdmin: json['isForAdmin'] ?? false,
      isForFinish: json['isForFinish'],
      isForDeliveryBoy: json['isForDeliveryBoy'],
      isForVendor: json['isForVendor'],
      isForDeliveryBoyFilters: json['isForDeliveryBoyFilters'],
      isForVendorFilters: json['isForVendorFilters'],
      isForClientFilters: json['isForClientFilters'],
      canDelete: json['canDelete'] ?? false,
      isForTracking: json['isForTracking'] ?? false,
      name: (json['name'] as Map).map(
        (key, value) => MapEntry(
          key,
          value?.toString() ?? '',
        ),
      ),
      description: (json['description'] as Map).map(
        (key, value) => MapEntry(
          key,
          value?.toString() ?? '',
        ),
      ),
      displayOrder: json['displayOrder'],
      supportedTypes: List<String>.from(
        json['supportedTypes'] ?? [],
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'key': key,
        'icon': icon,
        'isForFinish': isForFinish,
        'isForDeliveryBoy': isForDeliveryBoy,
        'isForVendor': isForVendor,
        'isForDeliveryBoyFilters': isForDeliveryBoyFilters,
        'isForVendorFilters': isForVendorFilters,
        'isForClientFilters': isForClientFilters,
        'canDelete': canDelete,
        'isForTracking': isForTracking,
        'name': name,
        'description': description,
        'displayOrder': displayOrder,
        'supportedTypes': supportedTypes,
      };
}
