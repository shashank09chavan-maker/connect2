import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_state.dart';
import 'storage/secure_storage_service.dart';

class AppController extends StateNotifier<AppState> {
  AppController()
      : super(const AppState.loading()) {
    initialize();
  }

  Future<void> initialize() async {
    final token =
        await SecureStorageService.getToken();

    if (token == null || token.isEmpty) {
      state = const AppState.unauthenticated();
      return;
    }

    // Later we'll validate the JWT with the backend.
    state = const AppState.authenticated();
  }

  Future<void> login() async {
    state = const AppState.authenticated();
  }

  Future<void> logout() async {
    await SecureStorageService.clearToken();
    state = const AppState.unauthenticated();
  }
}