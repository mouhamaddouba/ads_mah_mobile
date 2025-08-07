import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class NotificationsGetAllResponseDto {
  final String id;
  final String title;
  final List<String> topics;
  final String type;
  final DateTime createdAt;
  final MediaDto? image;

  NotificationsGetAllResponseDto({
    required this.id,
    required this.title,
    required this.type,
    required this.createdAt,
    required this.topics,
    required this.image,
  });

  factory NotificationsGetAllResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      NotificationsGetAllResponseDto(
        id: json['id'],
        title: json['title'],
        topics: List<String>.from(
          json['topics'],
        ),
        type: json['type'],
        createdAt: (json['createdAt'] as String).parseToDateTime!,
        image: json['image'] == null
            ? null
            : MediaDto.fromJson(
                json['image'],
              ),
      );
}
