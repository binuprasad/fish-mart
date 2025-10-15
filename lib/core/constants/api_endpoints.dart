import 'package:fin_meats/core/constants/app_config.dart';

class ApiEndpoints {
  static const String register = "${AppConfig.baseUrl}/user";
  static const String fish = "${AppConfig.baseUrl}/fishes";
  static const String getUser = "${AppConfig.baseUrl}/user";
  static const String createUserAddress = "${AppConfig.baseUrl}/user-address";
  
  static const String  getUserAddress = "${AppConfig.baseUrl}/user-address";
}
