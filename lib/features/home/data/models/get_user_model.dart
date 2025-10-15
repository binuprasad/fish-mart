
import 'dart:convert';

GetUserModel getUserFromJson(String str) => GetUserModel.fromJson(json.decode(str));

String getUserToJson(GetUserModel data) => json.encode(data.toJson());

class GetUserModel {
    int statusCode;
    bool success;
    String message;
    Data data;

    GetUserModel({
        required this.statusCode,
        required this.success,
        required this.message,
        required this.data,
    });

    factory GetUserModel.fromJson(Map<String, dynamic> json) => GetUserModel(
        statusCode: json["statusCode"],
        success: json["success"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "success": success,
        "message": message,
        "data": data.toJson(),
    };
}

class Data {
  int id;
  String? name;
  String? firebaseUid;
  String? phone;
  bool isLoggedIn;
  bool deleteFlag;

  Data({
    required this.id,
    this.name,
    this.firebaseUid,
    this.phone,
    required this.isLoggedIn,
    required this.deleteFlag,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"] ?? 0,
        name: json["name"] as String?,
        firebaseUid: json["firebaseUid"] as String?,
        phone: json["phone"] as String?,
        isLoggedIn: json["isLoggedIn"] ?? false,
        deleteFlag: json["deleteFlag"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "firebaseUid": firebaseUid,
        "phone": phone,
        "isLoggedIn": isLoggedIn,
        "deleteFlag": deleteFlag,
      };
}

