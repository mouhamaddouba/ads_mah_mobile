class SplashUiState {
  final bool isLoading;

  const SplashUiState({
    required this.isLoading,
  });

  const SplashUiState.defaultObj()
      : this(
          isLoading: false,
        );

  SplashUiState copyWith({
    bool? isLoading,
  }) =>
      SplashUiState(
        isLoading: isLoading ?? this.isLoading,
      );
}
