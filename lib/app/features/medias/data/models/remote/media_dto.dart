class MediaDto {
  final String id;
  final String url;
  final String uniqueName;
  final String name;
  final int size;
  final String type;
  final bool isProtected;
  final bool isEncrypted;
  final bool isPublic;
  final String fullUrl;

  MediaDto({
    required this.id,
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

  factory MediaDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      MediaDto(
        id: json['id'] ?? json['mediaId'],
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
