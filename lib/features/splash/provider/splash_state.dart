class SplashState {
  final bool isLoading;
  final bool isConnected;

  const SplashState({
    this.isLoading = true,
    this.isConnected = true,
  });

  SplashState copyWith({
    bool? isLoading,
    bool? isConnected,
  }) {
    return SplashState(
      isLoading: isLoading ?? false,
      isConnected: isConnected ?? this.isConnected,
    );
  }

  @override
  String toString() {
    return 'SplashState(isLoading: $isLoading, isConnected: $isConnected)';
  }
}
