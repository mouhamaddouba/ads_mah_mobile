import 'package:ads_mah_mobile/app/features/@base/interfaces/has_media.dart';

import '../../../medias/domain/entities/media.dart';
import '../../../shared/domain/entities/base_domain.dart';

class User extends BaseDomain implements HasMedia<Media?> {
  final String nickName;
  final String email;
  final String phoneNumber;
  final Media? image;
  final String? info;

  User({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.nickName,
    required this.email,
    required this.phoneNumber,
    required this.image,
    required this.info,
  });

  factory User.defaultObj() {
    return User(
      id: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      deletedAt: DateTime.now(),
      createdById: '',
      updatedById: '',
      deletedById: '',
      isVisible: true,
      displayOrder: 0,
      nickName: '',
      email: '',
      phoneNumber: '',
      image: Media.defaultObj(),
      info: null,
    );
  }

  User copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? createdById,
    String? updatedById,
    String? deletedById,
    bool? isVisible,
    int? displayOrder,
    String? nickName,
    String? email,
    String? phoneNumber,
    Media? image,
    String? info,
  }) =>
      User(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        createdById: createdById ?? this.createdById,
        updatedById: updatedById ?? this.updatedById,
        deletedById: deletedById ?? this.deletedById,
        isVisible: isVisible ?? this.isVisible,
        displayOrder: displayOrder ?? this.displayOrder,
        nickName: nickName ?? this.nickName,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        image: image ?? this.image,
        info: info ?? this.info,
      );

  @override
  List<Media?> get medias => [
        image,
      ];
}
