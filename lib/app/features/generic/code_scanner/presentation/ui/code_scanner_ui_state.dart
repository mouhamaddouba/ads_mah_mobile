class CodeScannerUiState {
  final String? code;
  final bool isFlashOn;
  final bool isFrontCamera;

  CodeScannerUiState({
    required this.code,
    required this.isFlashOn,
    required this.isFrontCamera,
  });

  CodeScannerUiState.defaultObj()
      : this(
          code: null,
          isFlashOn: false,
          isFrontCamera: false,
        );

  CodeScannerUiState copyWith({
    String? code,
    bool? isFlashOn,
    bool? isFrontCamera,
  }) =>
      CodeScannerUiState(
        code: code ?? this.code,
        isFlashOn: isFlashOn ?? this.isFlashOn,
        isFrontCamera: isFrontCamera ?? this.isFrontCamera,
      );
}
