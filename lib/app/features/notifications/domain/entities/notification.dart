import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';

class Notification {
  final int? id;
  final String? title;
  final String? description;
  final String? actionUrl;
  final String? imageUrl;

  const Notification({
    required this.id,
    required this.title,
    required this.description,
    required this.actionUrl,
    required this.imageUrl,
  });

  Notification.defaultObj()
      : this(
          id: -1,
          title: '',
          description: '',
          actionUrl: '',
          imageUrl: '',
        );

  factory Notification.fromJson(
    Map<String, dynamic> json,
  ) {
    return Notification(
      id: json['id'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      actionUrl: json['actionUrl'] as String?,
      imageUrl: (json['imageUrl'] as String?) == null
          ? null
          : '${AppUrls.serverUrl}/storage/${json['imageUrl'] as String}',
    );
  }

  Notification copyWith({
    int? id,
    String? title,
    String? description,
    String? actionUrl,
    String? imageUrl,
  }) =>
      Notification(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        actionUrl: actionUrl ?? this.actionUrl,
        imageUrl: imageUrl ?? this.imageUrl,
      );
}

// class Notification extends BaseDomain implements HasMedia<Media?> {
//   final String title;
//   final String content;
//   final List<String> topics;
//   final String type;
//   final Media? image;
//
//   Notification({
//     required super.id,
//     required super.createdAt,
//     required super.updatedAt,
//     required super.deletedAt,
//     required super.createdById,
//     required super.updatedById,
//     required super.deletedById,
//     required super.isVisible,
//     required super.displayOrder,
//     required this.title,
//     required this.content,
//     required this.type,
//     required this.topics,
//     required this.image,
//   });
//
//   factory Notification.defaultObj() => Notification(
//         id: const Uuid().v4(),
//         title: '',
//         content: '',
//         type: '',
//         createdAt: DateTime.now(),
//         topics: [],
//         image: null,
//         updatedAt: null,
//         deletedAt: null,
//         createdById: null,
//         updatedById: null,
//         deletedById: null,
//         isVisible: true,
//         displayOrder: 0,
//       );
//
//   Notification copyWith({
//     String? id,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     DateTime? deletedAt,
//     String? createdById,
//     String? updatedById,
//     String? deletedById,
//     bool? isVisible,
//     int? displayOrder,
//     String? title,
//     String? content,
//     String? type,
//     List<String>? topics,
//     Media? image,
//   }) =>
//       Notification(
//         id: id ?? this.id,
//         createdAt: createdAt ?? this.createdAt,
//         updatedAt: updatedAt ?? this.updatedAt,
//         deletedAt: deletedAt ?? this.deletedAt,
//         createdById: createdById ?? this.createdById,
//         updatedById: updatedById ?? this.updatedById,
//         deletedById: deletedById ?? this.deletedById,
//         isVisible: isVisible ?? this.isVisible,
//         displayOrder: displayOrder ?? this.displayOrder,
//         title: title ?? this.title,
//         content: content ?? this.content,
//         type: type ?? this.type,
//         topics: topics ?? this.topics,
//         image: image ?? this.image,
//       );
//
//   @override
//   List<Media?> get medias => [
//         image,
//       ];
// }