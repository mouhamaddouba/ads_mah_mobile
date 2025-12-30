import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_type_enum.dart';

import '../../../categories/domain/entities/category.dart';
import '../../../users/domain/entities/user_info.dart';
import '../../core/utils/ad_validation_utils.dart';
import '../../core/values/enums/ad_status_enum.dart';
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
  final String? location;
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
    this.location,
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
          location: 'موقع تجريبي',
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

    final priceOrZero = (json['price'] as int?)?.toInt();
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
          final boost = AdBoost.fromJson(
            boostMap,
          );

          boosts.add(
            boost,
          );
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
      type: (json['type'] as String?) == null
          ? null
          : AdTypeEnum.values.firstWhere(
              (
                AdTypeEnum type,
              ) =>
                  type.key == json['type'] as String,
            ),
      id: json['id'] as int?,
      user: user,
      category: category,
      title: json['title'] as String?,
      description: json['description'] as String?,
      priceText: price?.toString(),
      boosts: boosts,
      images: images,
      location: json['location'] as String?,
      status: (json['status'] as String?) == null
          ? null
          : AdStatusEnum.values.firstWhere(
              (
                AdStatusEnum status,
              ) =>
                  status.key == json['status'] as String,
            ),
      isFavorited: json['isFavorited'] as bool?,
      createdAt: _parseStupidDate(
        json['createdAt'] as String?,
      ),
      formattedCreatedAt: json['formattedCreatedAt'] as String?,
      publishedAt: _parseStupidDate(
        json['publishedAt'] as String?,
      ),
      formattedPublishedAt: json['formattedPublishedAt'] as String?,
      existingChatId: json['existingChatId'] as int?,
      favoritesCount: json['favoritesCount'] as int?,
      views: json['views'] as int?,
      specs: specs,
      relevantAds: relevantAds,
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
    String? location,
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
        location: location ?? this.location,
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
      );

  static DateTime? _parseStupidDate(
    String? date,
  ) {
    if (date == null) {
      return null;
    }

    final parsed = DateTime.parse(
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