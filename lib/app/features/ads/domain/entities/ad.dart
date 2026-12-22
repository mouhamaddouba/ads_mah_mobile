import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_type_enum.dart';

import '../../../categories/domain/entities/category.dart';
import '../../../users/domain/entities/user_info.dart';
import '../../core/utils/ad_validation_utils.dart';
import '../../core/values/enums/ad_status_enum.dart';
import 'ad_address_item.dart';
import 'ad_boost.dart';
import 'ad_image.dart';
import 'ad_spec.dart';

class Ad {
  final AdTypeEnum? type;
  final int? id;
  final UserInfo? user;
  final Category? category;
  final String? title;
  final String? description;
  final String? priceText;
  final List<AdBoost>? boosts;
  final List<AdImage>? images;
  final String? address;
  final int? governorateId;
  final int? cityId;
  final int? areaId;
  final AdStatusEnum? status;
  final bool? isFavorited;
  final DateTime? createdAt;
  final String? formattedCreatedAt;
  final DateTime? publishedAt;
  final String? formattedPublishedAt;
  final int? existingChatId;
  final int? favoritesCount;
  final int? views;
  final List<AdSpec>? specs;
  final List<Ad>? relevantAds;
  final AdAddressItem? governorate;
  final AdAddressItem? city;
  final AdAddressItem? area;

  int? get price {
    final isValid = AdValidationUtils.isQuantitativeValueValid(
      value: priceText,
    );

    if (!isValid) {
      return null;
    }

    return int.parse(
      priceText!,
    );
  }

  bool get isTitleValid => AdValidationUtils.isTitleValid(
        title: title,
      );

  bool get isDescriptionValid => AdValidationUtils.isDescriptionValid(
        description: description,
      );

  bool get isPriceValid => AdValidationUtils.isQuantitativeValueValid(
        value: priceText,
      );

  const Ad({
    this.type,
    this.id,
    this.user,
    this.category,
    this.title,
    this.description,
    this.priceText,
    this.boosts,
    this.images,
    this.address,
    this.status,
    this.isFavorited,
    this.createdAt,
    this.formattedCreatedAt,
    this.publishedAt,
    this.formattedPublishedAt,
    this.existingChatId,
    this.favoritesCount,
    this.views,
    this.specs,
    this.relevantAds,
    this.governorateId,
    this.cityId,
    this.areaId,
    this.governorate,
    this.city,
    this.area,
  });

  Ad.defaultObj()
      : this(
          type: AdTypeEnum.values.first,
          id: -1,
          user: UserInfo.defaultObj(),
          category: Category.defaultObj(),
          title: '',
          description: '',
          priceText: '',
          boosts: const [],
          images: const [],
          address: 'موقع تجريبي',
          status: AdStatusEnum.values.first,
          isFavorited: false,
          createdAt: DateTime.now(),
          formattedCreatedAt: '',
          publishedAt: DateTime.now(),
          formattedPublishedAt: '',
          existingChatId: -1,
          favoritesCount: -1,
          views: -1,
          specs: const [],
          relevantAds: const [],
          governorateId: -1,
          cityId: -1,
          areaId: -1,
          governorate: null,
          city: null,
          area: null,
        );

  factory Ad.fromJson(
    Map<String, dynamic> json,
  ) {
    final userMap = json['user'] as Map<String, dynamic>?;
    final user = userMap == null
        ? null
        : UserInfo.fromJson(
            userMap,
          );

    final categoryMap = json['category'] as Map<String, dynamic>?;
    final category = categoryMap == null
        ? null
        : Category.fromJson(
            categoryMap,
          );

    final priceOrZero = AppJsonUtils.asInt(json['price']);
    final price = priceOrZero == null
        ? null
        : priceOrZero <= 0
            ? null
            : priceOrZero;

    final boostsMaps = (json['boosts'] as List?)?.cast<Map<String, dynamic>?>();
    final boosts = <AdBoost>[];
    if (boostsMaps.isNotNullOrEmpty) {
      for (final boostMap in boostsMaps!) {
        if (boostMap != null) {
          final boost = AdBoost.tryFromJson(
            boostMap,
          );

          // Unknown boost types are skipped instead of failing the whole list
          if (boost != null) {
            boosts.add(
              boost,
            );
          }
        }
      }

      boosts.sort(
        (a, b) {
          final bPriority = AdBoostTypeEnum.values.indexOf(
            b.type,
          );
          final aPriority = AdBoostTypeEnum.values.indexOf(
            a.type,
          );
          return bPriority.compareTo(
            aPriority,
          );
        },
      );
    }

    List<AdImage>? images;

    if (json['image'] != null) {
      images = [
        AdImage.fromJson(
          json['image'] as Map<String, dynamic>,
        ),
      ];
    }

    final imagesMaps = (json['images'] as List?)?.cast<Map<String, dynamic>>();
    if (imagesMaps != null && imagesMaps.isNotEmpty) {
      images ??= [];

      images.addAll(
        imagesMaps.map(
          (
            Map<String, dynamic> imageMap,
          ) {
            final image = AdImage.fromJson(
              imageMap,
            );
            return image;
          },
        ).toList(),
      );
    }

    final specsMaps = (json['specs'] as List?)?.cast<Map<String, dynamic>>();
    List<AdSpec>? specs;
    if (specsMaps != null && specsMaps.isNotEmpty) {
      specs = specsMaps.map(
        (
          Map<String, dynamic> specMap,
        ) {
          final spec = AdSpec.fromJson(
            specMap,
          );
          return spec;
        },
      ).toList();
    }

    final relevantAdsMaps = (json['relevantAds'] as List?)?.cast<Map<String, dynamic>>();
    List<Ad>? relevantAds;
    if (relevantAdsMaps != null && relevantAdsMaps.isNotEmpty) {
      relevantAds = relevantAdsMaps.map(
        (
          Map<String, dynamic> relevantAdMap,
        ) {
          final relevantAd = Ad.fromJson(
            relevantAdMap,
          );
          return relevantAd;
        },
      ).toList();
    }

    return Ad(
      type: AppJsonUtils.enumByKey(
        AdTypeEnum.values,
        (AdTypeEnum type) => type.key,
        json['type'],
      ),
      id: AppJsonUtils.asInt(json['id']),
      user: user,
      category: category,
      title: AppJsonUtils.asString(json['title']),
      description: AppJsonUtils.asString(json['description']),
      priceText: price?.toString(),
      boosts: boosts,
      images: images,
      address: AppJsonUtils.asString(json['address']),
      status: AppJsonUtils.enumByKey(
        AdStatusEnum.values,
        (AdStatusEnum status) => status.key,
        json['status'],
      ),
      isFavorited: AppJsonUtils.asBool(json['isFavorited']),
      createdAt: _parseStupidDate(
        json['createdAt'] as String?,
      ),
      formattedCreatedAt: json['formattedCreatedAt'] as String?,
      publishedAt: _parseStupidDate(
        json['publishedAt'] as String?,
      ),
      formattedPublishedAt: json['formattedPublishedAt'] as String?,
      existingChatId: AppJsonUtils.asInt(json['existingChatId']),
      favoritesCount: AppJsonUtils.asInt(json['favoritesCount']),
      views: AppJsonUtils.asInt(json['views']),
      specs: specs,
      relevantAds: relevantAds,
      governorateId: AppJsonUtils.asInt(json['governorateId']),
      cityId: AppJsonUtils.asInt(json['cityId']),
      areaId: AppJsonUtils.asInt(json['areaId']),
      governorate: json['governorate'] == null
          ? null
          : AdAddressItem.fromJson(
              json['governorate'] as Map<String, dynamic>,
            ),
      city: json['city'] == null
          ? null
          : AdAddressItem.fromJson(
              json['city'] as Map<String, dynamic>,
            ),
      area: json['area'] == null
          ? null
          : AdAddressItem.fromJson(
              json['area'] as Map<String, dynamic>,
            ),
    );
  }

  Ad copyWith({
    AdTypeEnum? type,
    int? id,
    UserInfo? user,
    Category? category,
    String? title,
    String? description,
    String? priceText,
    List<AdBoost>? boosts,
    List<AdImage>? images,
    String? address,
    AdStatusEnum? status,
    bool? isFavorited,
    DateTime? createdAt,
    String? formattedCreatedAt,
    DateTime? publishedAt,
    String? formattedPublishedAt,
    int? existingChatId,
    int? favoritesCount,
    int? views,
    List<AdSpec>? specs,
    List<Ad>? relevantAds,
    int? governorateId,
    int? cityId,
    int? areaId,
    AdAddressItem? governorate,
    AdAddressItem? city,
    AdAddressItem? area,
  }) =>
      Ad(
        type: type ?? this.type,
        id: id ?? this.id,
        user: user ?? this.user,
        category: category ?? this.category,
        title: title ?? this.title,
        description: description ?? this.description,
        priceText: priceText ?? this.priceText,
        boosts: boosts ?? this.boosts,
        images: images ?? this.images,
        address: address ?? this.address,
        status: status ?? this.status,
        isFavorited: isFavorited ?? this.isFavorited,
        createdAt: createdAt ?? this.createdAt,
        formattedCreatedAt: formattedCreatedAt ?? this.formattedCreatedAt,
        publishedAt: publishedAt ?? this.publishedAt,
        formattedPublishedAt: formattedPublishedAt ?? this.formattedPublishedAt,
        existingChatId: existingChatId ?? this.existingChatId,
        favoritesCount: favoritesCount ?? this.favoritesCount,
        views: views ?? this.views,
        specs: specs ?? this.specs,
        relevantAds: relevantAds ?? this.relevantAds,
        governorateId: governorateId ?? this.governorateId,
        cityId: cityId ?? this.cityId,
        areaId: areaId ?? this.areaId,
        governorate: governorate ?? this.governorate,
        city: city ?? this.city,
        area: area ?? this.area,
      );

  static DateTime? _parseStupidDate(
    String? date,
  ) {
    if (date == null || date.isEmpty) {
      return null;
    }

    final parsed = DateTime.tryParse(
      date.replaceFirst(
        " ",
        "T",
      ),
    );

    return parsed;
  }

  // @override
// bool operator ==(
//   Object other,
// ) =>
//     identical(
//       this,
//       other,
//     ) ||
//     other is Ad && id == other.id;
//
// @override
// int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Ad($id $title)';
  }
}
