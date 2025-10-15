import 'package:dio/dio.dart';
import 'package:fin_meats/core/constants/api_endpoints.dart';
import 'package:fin_meats/features/home/data/models/get_fish_model.dart';
import 'package:fin_meats/features/home/data/models/get_user_model.dart';

import '../models/get_user_address_model.dart';

class HomeServices {
  final Dio _dio = Dio();

  Future<GetUserModel> getUser(String firebaseUid) async {
    try {
      final response = await _dio.get('${ApiEndpoints.getUser}/$firebaseUid');
      if (response.statusCode == 200) {
        return GetUserModel.fromJson(response.data);
      } else {
        throw Exception(response.data['message']);
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? e.message);
    }
  }

  Future<void> createAddress(
    String address,
    String city,
    String state,
    String country,
    String pincode,
    String uid,
    String mobile,
   
  ) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.createUserAddress,
        data: {
          "address": address,
          "city": city,
          "state": state,
          "country": country,
          "pincode": pincode,
          "mobile": mobile,
          "user_id": uid,
         
        },
        options: Options(headers: {"Content-Type": "application/json"}),
      );
      if (response.statusCode == 200  || response.statusCode == 201) {
        print("API Response: ${response.data}");
        print("API Response: ${response.requestOptions.data}");

      } else {
        print("---------Response status: ${response.statusCode}");
        print("====--------Response data: ${response.data}");
        throw Exception("Failed to register user: ${response.statusMessage}");
      }
    } on DioException catch (e) {
      print("API Error: ${e.response?.data ?? e.message}");
      rethrow;
    }
  }

  Future<GetUserAddressModel> getUserAddress(String id) async {
    try {
      final response = await _dio.get('${ApiEndpoints.getUserAddress}/$id');

      if (response.statusCode == 200) {
        return GetUserAddressModel.fromJson(response.data);
      } else {
        throw Exception(response.data['message']);
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? e.message);
    }
  }

  Future<GetFishResponseModel> getFish()async{
    try {
      final response = await _dio.get(ApiEndpoints.fish);
      print('fish response: ${response.data}');
      if(response.statusCode == 200 || response.statusCode == 201){
        print(' status code: ${response.statusCode}');
        return GetFishResponseModel.fromJson(response.data);
      }else{
         print(' status code: ${response.statusCode}');
        throw Exception('Failed to load fish data');
      }
      
    } catch (e) {
       print(' catch error: $e');
      throw Exception(e.toString());
      
    }
  }
}
