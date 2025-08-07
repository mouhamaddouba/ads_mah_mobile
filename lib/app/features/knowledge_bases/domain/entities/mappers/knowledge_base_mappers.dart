import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';

import '../../../data/models/remote/response/knowledge_bases_get_all_response_dto.dart';
import '../knowledge_base.dart';

extension KnowledgeBasesGetAllResponseDtoExtensions on KnowledgeBasesGetAllResponseDto {
  KnowledgeBase get toDomain => KnowledgeBase(
        id: id,
        title: title,
        content: content,
        keywords: keywords,
        knowledgeClassify: knowledgeClassify,
        image: image?.toDomain,
        video: video?.toDomain,
        displayOrder: displayOrder,
      );
}

extension ListKnowledgeBasesGetAllResponseDtoExtensions on List<KnowledgeBasesGetAllResponseDto> {
  List<KnowledgeBase> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
