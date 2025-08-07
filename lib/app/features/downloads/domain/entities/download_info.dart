import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';

class DownloadInfo {
  final String url;
  final String mediaId;
  final String fileName;
  final String path;
  final int sent;
  final int total;
  final bool isDownloading;
  final bool isPaused;

  String get sentString => sent.humanReadableSize(
        2,
      );

  String get totalString => total.humanReadableSize(
        2,
      );

  String get progressString => '$sentString / $totalString';

  double get percent => total == 0 ? 0 : sent / total;

  String get percentString => percent.toStringAsFixed(
        2,
      );

  bool get isEmpty => sent == total && sent == 0;

  bool get isCompleted => percent == 1.0;

  DownloadInfo({
    required this.url,
    required this.mediaId,
    required this.fileName,
    required this.path,
    required this.sent,
    required this.total,
    required this.isDownloading,
    required this.isPaused,
  });

  DownloadInfo.defaultObj()
      : this(
          url: '',
          mediaId: '',
          fileName: '',
          path: '',
          sent: 0,
          total: 0,
          isDownloading: false,
          isPaused: false,
        );

  DownloadInfo copyWith({
    String? url,
    String? mediaId,
    String? fileName,
    String? path,
    int? sent,
    int? total,
    bool? isDownloading,
    bool? isPaused,
  }) =>
      DownloadInfo(
        url: url ?? this.url,
        mediaId: mediaId ?? this.mediaId,
        fileName: fileName ?? this.fileName,
        path: path ?? this.path,
        sent: sent ?? this.sent,
        total: total ?? this.total,
        isDownloading: isDownloading ?? this.isDownloading,
        isPaused: isPaused ?? this.isPaused,
      );

  factory DownloadInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      DownloadInfo(
        url: json['url'],
        mediaId: json['mediaId'],
        fileName: json['fileName'],
        path: json['path'],
        sent: json['sent'],
        total: json['total'],
        isDownloading: json['isDownloading'],
        isPaused: json['isPaused'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'url': url,
        'mediaId': mediaId,
        'fileName': fileName,
        'path': path,
        'sent': sent,
        'total': total,
        'isDownloading': isDownloading,
        'isPaused': isPaused,
      };

  @override
  String toString() {
    return '[$fileName]: $sentString / $totalString';
    // return '$mediaId: $sentString / $totalString --> $path';
  }
}
