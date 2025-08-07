import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class NotificationsGetResponseDto {
  final String id;
  final String title;
  final String content;
  final List<String> topics;
  final String type;
  final DateTime createdAt;
  final MediaDto? image;

  NotificationsGetResponseDto({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.createdAt,
    required this.topics,
    required this.image,
  });

  factory NotificationsGetResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      NotificationsGetResponseDto(
        id: json['id'],
        title: json['title'],
        content: json['content'],
        topics: List<String>.from(
          json['topics'],
        ),
        type: json['type'],
        createdAt: (json['createdAt'] as String).parseToDateTime!,
        image: json['image'] != null
            ? MediaDto.fromJson(
                json['image'],
              )
            : null,
      );
}
