import 'package:flutter/foundation.dart' show immutable;

import '../../domain/entities/download_info.dart';

@immutable
class DownloadManagerUiState {
  final Map<String, DownloadInfo> downloadsInfoMap;

  const DownloadManagerUiState({
    required this.downloadsInfoMap,
  });

  DownloadManagerUiState.defaultObj()
      : this(
          downloadsInfoMap: {},
        );

  DownloadManagerUiState copyWith({
    Map<String, DownloadInfo>? downloadsInfoMap,
  }) =>
      DownloadManagerUiState(
        downloadsInfoMap: downloadsInfoMap ?? this.downloadsInfoMap,
      );
}
