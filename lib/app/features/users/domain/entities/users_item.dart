import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/review_info.dart';

class UsersItem {
  final String id;
  final String nickName;
  final String email;
  final String? countryCode;
  final String phoneNumber;
  final Media? image;
  final ReviewInfo reviewInfo;

  UsersItem({
    required this.id,
    required this.nickName,
    required this.email,
    required this.countryCode,
    required this.phoneNumber,
    required this.image,
    required this.reviewInfo,
  });

  factory UsersItem.defaultObj() {
    return UsersItem(
      id: '',
      nickName: '',
      email: '',
      countryCode: null,
      phoneNumber: '',
      image: null,
      reviewInfo: ReviewInfo.defaultObj(),
    );
  }

  @override
  String toString() {
    return '$id, $nickName, $email, $phoneNumber';
  }
}
