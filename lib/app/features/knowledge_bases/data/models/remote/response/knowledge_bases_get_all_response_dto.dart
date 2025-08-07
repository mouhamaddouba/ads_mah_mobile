import 'package:ads_mah_mobile/app/features/medias/data/models/remote/media_dto.dart';

class KnowledgeBasesGetAllResponseDto {
  final String id;
  final String title;
  final String content;
  final List<String> keywords;
  final String knowledgeClassify;
  final MediaDto? image;
  final MediaDto? video;
  final int displayOrder;

  KnowledgeBasesGetAllResponseDto({
    required this.id,
    required this.title,
    required this.content,
    required this.keywords,
    required this.knowledgeClassify,
    required this.image,
    required this.video,
    required this.displayOrder,
  });

  factory KnowledgeBasesGetAllResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      KnowledgeBasesGetAllResponseDto(
        id: json['id'],
        title: json['title'],
        content: json['content'],
        keywords: List<String>.from(
          json['keywords'],
        ),
        knowledgeClassify: json['knowledgeClassify'],
        image: json['image'] != null
            ? MediaDto.fromJson(
                json['image'],
              )
            : null,
        video: json['video'] != null
            ? MediaDto.fromJson(
                json['video'],
              )
            : null,
        displayOrder: json['displayOrder'],
      );
}
