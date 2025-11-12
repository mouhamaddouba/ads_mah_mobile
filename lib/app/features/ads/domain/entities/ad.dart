import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_type_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';

import '../../../@application/categories/domain/entities/category.dart';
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
  final String price;
  final bool isGiveAway;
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
    required this.isGiveAway,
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
        user: AuthUserData.defaultObject(),
        category: Category.defaultObj(),
        title: '',
        description: '',
        price: '',
        isGiveAway: false,
        boosts: null,
        images: [],
        location: '',
        status: AdStatusEnum.values.first,
        isFavorited: false,
        formattedPublishedAt: '',
      );

  Ad copyWith({
    AdTypeEnum? type,
    int? id,
    AuthUserData? user,
    Category? category,
    String? title,
    String? description,
    String? price,
    bool? isGiveAway,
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
        isGiveAway: isGiveAway ?? this.isGiveAway,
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