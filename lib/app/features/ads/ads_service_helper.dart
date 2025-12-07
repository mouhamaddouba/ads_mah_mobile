import 'dart:convert';

import 'core/values/enums/ad_type_enum.dart';
import 'core/values/enums/ads_sort_type_enum.dart';

final class AdsServiceHelper {
  const AdsServiceHelper._();

  static String buildDefaultFilters({
    required AdTypeEnum adType,
    required AdsSortTypeEnum sortType,
    double? minPrice,
    double? maxPrice,
  }) {
    final json = <Map<String, dynamic>>[
      {
        "name": "price",
        "valueConstraints": [
          {
            "name": "min",
            "value": minPrice?.toString() ?? "",
          },
          {
            "name": "max",
            "value": maxPrice?.toString() ?? "",
          },
        ],
      },
      {
        "name": "orderBy",
        "selectedValue": {
          "name": sortType.key,
        },
        "valueList": [
          {
            "name": "popular",
          },
          {
            "name": "newest",
          },
          {
            "name": "oldest",
          },
          {
            "name": "priceAsc",
          },
          {
            "name": "priceDesc",
          },
        ],
      },
      {
        "name": "type",
        "selectedValue": {
          "name": adType.key,
        },
        "valueList": [
          {
            "name": "on_offer",
          },
          {
            "name": "wanted",
          },
        ],
      },
    ];

    return "\"${jsonEncode(
      json,
    )}\"";
  }
}