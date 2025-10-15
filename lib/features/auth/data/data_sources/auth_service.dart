import 'package:dio/dio.dart';
import 'package:fin_meats/core/constants/api_endpoints.dart';

class AuthService {
  final Dio _dio = Dio();

  Future<void> registerUser({
    required String name,
    required String firebaseUid,
    required String phone,
  }) async {
    const String apiUrl = ApiEndpoints.register;
    try {
      final response = await _dio.post(
        apiUrl,

        data: {"name": name, "firebaseUid": firebaseUid, "phone": phone},
        options: Options(headers: {"Content-Type": "application/json"}),
      );
      print('${response}----response of create user');

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("API Response: ${response.data}");
      } else {
        throw Exception("Failed to register user: ${response.statusMessage}");
      }
    } on DioException catch (e) {
      print("API Error: ${e.response?.data ?? e.message}");
      rethrow;
    }
  }
}
