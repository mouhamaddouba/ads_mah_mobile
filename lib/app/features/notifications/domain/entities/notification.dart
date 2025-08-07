import 'package:ads_mah_mobile/app/features/@base/interfaces/has_media.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/base_domain.dart';
import 'package:uuid/uuid.dart';

class Notification extends BaseDomain implements HasMedia<Media?> {
  final String title;
  final String content;
  final List<String> topics;
  final String type;
  final Media? image;

  Notification({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.title,
    required this.content,
    required this.type,
    required this.topics,
    required this.image,
  });

  factory Notification.defaultObj() => Notification(
        id: const Uuid().v4(),
        title: '',
        content: '',
        type: '',
        createdAt: DateTime.now(),
        topics: [],
        image: null,
        updatedAt: null,
        deletedAt: null,
        createdById: null,
        updatedById: null,
        deletedById: null,
        isVisible: true,
        displayOrder: 0,
      );

  Notification copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? createdById,
    String? updatedById,
    String? deletedById,
    bool? isVisible,
    int? displayOrder,
    String? title,
    String? content,
    String? type,
    List<String>? topics,
    Media? image,
  }) =>
      Notification(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        createdById: createdById ?? this.createdById,
        updatedById: updatedById ?? this.updatedById,
        deletedById: deletedById ?? this.deletedById,
        isVisible: isVisible ?? this.isVisible,
        displayOrder: displayOrder ?? this.displayOrder,
        title: title ?? this.title,
        content: content ?? this.content,
        type: type ?? this.type,
        topics: topics ?? this.topics,
        image: image ?? this.image,
      );

  @override
  List<Media?> get medias => [
        image,
      ];
}
