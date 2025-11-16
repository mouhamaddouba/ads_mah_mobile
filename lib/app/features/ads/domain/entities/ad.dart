import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_type_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';

import '../../../categories/domain/entities/category.dart';
import '../../core/utils/ad_validation_utils.dart';
import '../../core/values/enums/ad_status_enum.dart';
import 'ad_boost.dart';
import 'ad_image.dart';

class Ad {
  final AdTypeEnum type;
  final int id;
  final AuthUserData user;
  final Category category;
  final String title;
  final String description;
  final double? price;
  final List<AdBoost>? boosts;
  final List<AdImage> images;
  final String? location;
  final AdStatusEnum status;
  final bool isFavorited;
  final String formattedPublishedAt;

  bool get isTitleValid => AdValidationUtils.isTitleValid(
        title: title,
      );

  bool get isDescriptionValid => AdValidationUtils.isDescriptionValid(
        description: description,
      );

  bool get isPriceValid => AdValidationUtils.isPriceValid(
        price: price,
      );

  const Ad({
    required this.type,
    required this.id,
    required this.user,
    required this.category,
    required this.title,
    required this.description,
    required this.price,
    required this.boosts,
    required this.images,
    required this.location,
    required this.status,
    this.isFavorited = false,
    required this.formattedPublishedAt,
  });

  factory Ad.defaultObj() => Ad(
        type: AdTypeEnum.values.first,
        id: 0,
        user: AuthUserData.defaultObj(),
        category: Category.defaultObj(),
        title: '',
        description: '',
        price: null,
        boosts: null,
        images: [],
        location: '',
        status: AdStatusEnum.values.first,
        isFavorited: false,
        formattedPublishedAt: '',
      );

  factory Ad.fromJson(
    Map<String, dynamic> json,
  ) {
    final userMap = json['user'] as Map<String, dynamic>;
    final user = AuthUserData.defaultObj().copyWith(
      username: userMap['username'] as String?,
      profilePictureUri: (userMap['profilePic'] as String?) == null
          ? null
          : '${AppUrls.serverUrl}/storage/${userMap['profilePic'] as String?}',
    );

    final categoryMap = json['category'] as Map<String, dynamic>;
    final category = Category.defaultObj().copyWith(
      id: categoryMap['id'] as int?,
      title: categoryMap['title'] as String?,
    );

    final priceOrZero = (json['price'] as int?)?.toDouble();
    final price = priceOrZero == null
        ? null
        : priceOrZero <= 0
            ? null
            : priceOrZero;

    final boostsMaps = (json['boosts'] as List?)?.cast<Map<String, dynamic>>();
    List<AdBoost>? boosts;
    if (boostsMaps != null && boostsMaps.isNotEmpty) {
      boosts = boostsMaps.map(
        (
          Map<String, dynamic> boostMap,
        ) {
          final boost = AdBoost.fromJson(
            boostMap,
          );
          return boost;
        },
      ).toList()
        ..sort(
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

    final imagesMaps = (json['images'] as List?)?.cast<Map<String, dynamic>>();
    List<AdImage>? images;
    if (imagesMaps != null && imagesMaps.isNotEmpty) {
      images = imagesMaps.map(
        (
          Map<String, dynamic> imageMap,
        ) {
          final image = AdImage.fromJson(
            imageMap,
          );
          return image;
        },
      ).toList();
    }

    return Ad.defaultObj().copyWith(
      type: AdTypeEnum.values.firstWhere(
        (
          AdTypeEnum type,
        ) =>
            type.key == json['type'] as String?,
        orElse: () => AdTypeEnum.values.first,
      ),
      id: json['id'] as int?,
      user: user,
      category: category,
      title: json['title'] as String?,
      description: json['description'] as String?,
      price: price,
      boosts: boosts,
      images: images,
      location: json['location'] as String?,
      status: AdStatusEnum.values.firstWhere(
          (
            AdStatusEnum status,
          ) =>
              status.key == json['status'] as String?,
          orElse: () => AdStatusEnum.values.first),
      isFavorited: json['isFavorited'] as bool?,
      formattedPublishedAt: json['formattedPublishedAt'] as String?,
    );
  }

  Ad copyWith({
    AdTypeEnum? type,
    int? id,
    AuthUserData? user,
    Category? category,
    String? title,
    String? description,
    double? price,
    List<AdBoost>? boosts,
    List<AdImage>? images,
    String? location,
    AdStatusEnum? status,
    bool? isFavorited,
    String? formattedPublishedAt,
  }) =>
      Ad(
        type: type ?? this.type,
        id: id ?? this.id,
        user: user ?? this.user,
        category: category ?? this.category,
        title: title ?? this.title,
        description: description ?? this.description,
        price: price ?? this.price,
        boosts: boosts ?? this.boosts,
        images: images ?? this.images,
        location: location ?? this.location,
        status: status ?? this.status,
        isFavorited: isFavorited ?? this.isFavorited,
        formattedPublishedAt: formattedPublishedAt ?? this.formattedPublishedAt,
      );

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
}