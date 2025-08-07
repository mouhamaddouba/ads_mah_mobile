import 'package:ads_mah_mobile/app/features/@base/interfaces/has_media.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:uuid/uuid.dart';

class KnowledgeBase implements HasMedia<Media?> {
  final String id;
  final String title;
  final String content;
  final List<String> keywords;
  final String knowledgeClassify;
  final Media? image;
  final Media? video;
  final int displayOrder;

  KnowledgeBase({
    required this.id,
    required this.title,
    required this.content,
    required this.keywords,
    required this.knowledgeClassify,
    required this.image,
    required this.video,
    required this.displayOrder,
  });

  factory KnowledgeBase.defaultObj() => KnowledgeBase(
        id: const Uuid().v4(),
        title: '',
        content: '',
        keywords: [],
        knowledgeClassify: '',
        image: null,
        video: null,
        displayOrder: 0,
      );

  KnowledgeBase copyWith({
    String? id,
    String? title,
    String? content,
    List<String>? keywords,
    String? knowledgeClassify,
    Media? image,
    Media? video,
    int? displayOrder,
  }) =>
      KnowledgeBase(
        id: id ?? this.id,
        title: title ?? this.title,
        content: content ?? this.content,
        keywords: keywords ?? this.keywords,
        knowledgeClassify: knowledgeClassify ?? this.knowledgeClassify,
        image: image ?? this.image,
        video: video ?? this.video,
        displayOrder: displayOrder ?? this.displayOrder,
      );

  @override
  List<Media?> get medias => [
        image,
      ];
}
