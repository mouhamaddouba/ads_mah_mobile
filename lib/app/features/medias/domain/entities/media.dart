import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/base_domain.dart';

class Media extends BaseDomain {
  final String url;
  final String uniqueName;
  final String name;
  final int size;
  final String type;
  final bool isProtected;
  final bool isEncrypted;
  final bool isPublic;
  final String fullUrl;

  Media({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.url,
    required this.uniqueName,
    required this.name,
    required this.size,
    required this.type,
    required this.isProtected,
    required this.isEncrypted,
    required this.isPublic,
    required this.fullUrl,
  });

  factory Media.defaultObj() {
    return Media(
      id: '',
      url: '',
      uniqueName: '',
      name: '',
      size: 0,
      type: '',
      isProtected: false,
      isEncrypted: false,
      isPublic: false,
      fullUrl: '',
      createdAt: DateTime.now().toUtc(),
      updatedAt: null,
      deletedAt: null,
      createdById: '',
      updatedById: '',
      deletedById: '',
      isVisible: true,
      displayOrder: 0,
    );
  }

  Media copyWith({
    String? id,
    String? url,
    String? uniqueName,
    String? name,
    int? size,
    String? type,
    bool? isProtected,
    bool? isEncrypted,
    bool? isPublic,
    String? fullUrl,
    String? localPath,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? createdById,
    String? updatedById,
    String? deletedById,
    bool? isVisible,
    int? displayOrder,
  }) =>
      Media(
        id: id ?? this.id,
        url: url ?? this.url,
        uniqueName: uniqueName ?? this.uniqueName,
        name: name ?? this.name,
        size: size ?? this.size,
        type: type ?? this.type,
        isProtected: isProtected ?? this.isProtected,
        isEncrypted: isEncrypted ?? this.isEncrypted,
        isPublic: isPublic ?? this.isPublic,
        fullUrl: fullUrl ?? this.fullUrl,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        createdById: createdById ?? this.createdById,
        updatedById: updatedById ?? this.updatedById,
        deletedById: deletedById ?? this.deletedById,
        isVisible: isVisible ?? this.isVisible,
        displayOrder: displayOrder ?? this.displayOrder,
      );

  String get readableSize {
    const suffixes = [
      'B',
      'KB',
      'MB',
      'GB',
      'TB',
    ];

    double sizeInBytes = size.toDouble();

    int i = 0;
    while (sizeInBytes >= 1024 && i < suffixes.length - 1) {
      sizeInBytes /= 1024;
      i++;
    }

    final sizeInBytesString = sizeInBytes.toStringAsFixed(
      2,
    );
    final suffix = suffixes[i];

    return '$sizeInBytesString $suffix';
  }

  bool get isImage {
    final imageExtensions = [
      'jpg',
      'jpeg',
      'png',
      'gif',
      'bmp',
      'webp',
      'tiff',
    ];

    final fileExtension = type
        .split(
          '/',
        )
        .last
        .toLowerCase();

    final extensionCondition = imageExtensions.contains(
      fileExtension,
    );

    final imageMimeCondition = type.startsWith(
      'image/',
    );

    return extensionCondition || imageMimeCondition;
  }

  bool get isVideo {
    final videoExtensions = [
      'mp4',
      'avi',
      'mov',
      'wmv',
      'flv',
      'mkv',
      'webm',
    ];

    final fileExtension = type
        .split(
          '/',
        )
        .last
        .toLowerCase();

    final extensionCondition = videoExtensions.contains(
      fileExtension,
    );

    final videoMimeCondition = type.startsWith(
      'video/',
    );

    return extensionCondition || videoMimeCondition;
  }

  bool get isPdf {
    final pdfExtensions = [
      'pdf',
    ];

    final fileExtension = type
        .split(
          '/',
        )
        .last
        .toLowerCase();

    final extensionCondition = pdfExtensions.contains(
      fileExtension,
    );

    final pdfMimeCondition = type == 'application/pdf';

    return extensionCondition || pdfMimeCondition;
  }

  factory Media.fromJson(
    Map<String, dynamic> json,
  ) =>
      Media(
        id: json['id'],
        createdAt: (json['createdAt'] as String).parseToDateTime!,
        updatedAt: (json['updatedAt'] as String?).parseToDateTime,
        deletedAt: (json['deletedAt'] as String?).parseToDateTime,
        createdById: json['createdById'],
        updatedById: json['updatedById'],
        deletedById: json['deletedById'],
        isVisible: json['isVisible'],
        displayOrder: json['displayOrder'],
        url: json['url'],
        uniqueName: json['uniqueName'],
        name: json['name'],
        size: json['size'] ?? 0,
        type: json['type'],
        isProtected: json['isProtected'],
        isEncrypted: json['isEncrypted'] ?? false,
        isPublic: json['isPublic'] ?? false,
        fullUrl: json['fullUrl'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'deletedAt': deletedAt?.toIso8601String(),
        'createdById': createdById,
        'updatedById': updatedById,
        'deletedById': deletedById,
        'isVisible': isVisible,
        'displayOrder': displayOrder,
        'url': url,
        'uniqueName': uniqueName,
        'name': name,
        'size': size,
        'type': type,
        'isProtected': isProtected,
        'isEncrypted': isEncrypted,
        'isPublic': isPublic,
        'fullUrl': fullUrl,
      };
}
