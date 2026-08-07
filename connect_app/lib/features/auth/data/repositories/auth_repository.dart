import '../../../../core/storage/secure_storage_service.dart';
import '../datasource/auth_api.dart';
import '../models/auth_response.dart';

class AuthRepository {
  final AuthApi _api = AuthApi();

  Future<AuthResponse> loginWithFirebase(String idToken) async {
    final result = await _api.firebaseLogin(idToken);

    await SecureStorageService.saveToken(
      result.accessToken,
    );

    return result;
  }
}