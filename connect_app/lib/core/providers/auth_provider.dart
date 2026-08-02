import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/secure_storage_service.dart';

final authStateProvider =
    StateNotifierProvider<AuthStateNotifier, bool>(
  (ref) => AuthStateNotifier(),
);

class AuthStateNotifier extends StateNotifier<bool> {
  AuthStateNotifier() : super(false) {
    load();
  }

  Future<void> load() async {
    final token = await SecureStorageService.getToken();
    state = token != null;
  }

  Future<void> login() async {
    state = true;
  }

  Future<void> logout() async {
    await SecureStorageService.clearToken();
    state = false;
  }
}