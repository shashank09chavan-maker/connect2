import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/auth_repository.dart';
import '../services/google_auth_service.dart';

final authControllerProvider =
    AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);

class AuthController extends AsyncNotifier<void> {
  final AuthRepository _repository = AuthRepository();

  @override
  Future<void> build() async {}

  Future<void> login() async {
    state = const AsyncLoading();

    try {
      print("========================================");
      print("STEP 1 - Starting Google Sign In");
      print("========================================");

      final firebaseToken = await GoogleAuthService.signIn();

      print("========================================");
      print("STEP 2 - Firebase Sign In Success");
      print("========================================");

      if (firebaseToken == null) {
        throw Exception("Failed to obtain Firebase token.");
      }

      print("========================================");
      print("STEP 3 - Firebase Token Received");
      print("========================================");
      print(firebaseToken);

      print("========================================");
      print("STEP 4 - Calling FastAPI");
      print("========================================");

      final response =
          await _repository.loginWithFirebase(firebaseToken);

      print("========================================");
      print("STEP 5 - FastAPI Login Successful");
      print("========================================");

      print("Access Token:");
      print(response.accessToken);

      // Authentication completed successfully.
      // Navigation will be handled by LoginScreen.
      state = const AsyncData(null);

      print("========================================");
      print("LOGIN FLOW COMPLETED");
      print("========================================");
    } catch (e, st) {
      print("========================================");
      print("AUTHENTICATION ERROR");
      print("========================================");
      print(e);
      print(st);

      state = AsyncError(e, st);
    }
  }
}