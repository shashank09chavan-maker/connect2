enum AppStatus {
  loading,
  authenticated,
  unauthenticated,
}

class AppState {
  final AppStatus status;

  const AppState({
    required this.status,
  });

  bool get isLoading => status == AppStatus.loading;

  bool get isAuthenticated =>
      status == AppStatus.authenticated;

  bool get isUnauthenticated =>
      status == AppStatus.unauthenticated;

  const AppState.loading()
      : status = AppStatus.loading;

  const AppState.authenticated()
      : status = AppStatus.authenticated;

  const AppState.unauthenticated()
      : status = AppStatus.unauthenticated;
}