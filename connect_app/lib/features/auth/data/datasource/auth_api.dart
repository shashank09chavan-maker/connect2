import 'package:dio/dio.dart';

import '../../../../core/network/dio_client.dart';
import '../models/auth_response.dart';

class AuthApi {
  final Dio _dio = DioClient.dio;

  Future<AuthResponse> firebaseLogin(String idToken) async {
    final response = await _dio.post(
      "/auth/firebase",
      data: {
        "id_token": idToken,
      },
    );

    return AuthResponse.fromJson(response.data);
  }
}