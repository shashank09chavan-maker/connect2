class ApiConstants {
  ApiConstants._();

  // Android Emulator
  static const String baseUrl = "http://10.0.2.2:8000/api/v1";

  // Physical device
  // static const String baseUrl = "http://YOUR_PC_IP:8000/api/v1";

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 20);
}