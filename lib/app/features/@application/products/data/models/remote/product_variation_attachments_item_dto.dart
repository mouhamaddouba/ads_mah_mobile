import 'package:ads_mah_mobile/app/features/attachments/data/models/remote/attachment_dto.dart';

class ProductVariationAttachmentsItemDto {
  final String id;
  final AttachmentDto attachment;
  final String productVariationId;

  const ProductVariationAttachmentsItemDto({
    required this.id,
    required this.attachment,
    required this.productVariationId,
  });

  factory ProductVariationAttachmentsItemDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductVariationAttachmentsItemDto(
      id: json['id'],
      attachment: AttachmentDto.fromJson(
        json['attachment'],
      ),
      productVariationId: json['productVariationId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'attachment': attachment.toJson(),
      'productVariationId': productVariationId,
    };
  }
}
