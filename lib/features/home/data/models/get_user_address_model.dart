

import 'dart:convert';

GetUserAddressModel getUserAddressFromJson(String str) => GetUserAddressModel.fromJson(json.decode(str));

String getUserAddressToJson(GetUserAddressModel data) => json.encode(data.toJson());

class GetUserAddressModel {
    int statusCode;
    bool success;
    String message;
    List<Datum> data;

    GetUserAddressModel({
        required this.statusCode,
        required this.success,
        required this.message,
        required this.data,
    });

    factory GetUserAddressModel.fromJson(Map<String, dynamic> json) => GetUserAddressModel(
        statusCode: json["statusCode"],
        success: json["success"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "success": success,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datum {
    int id;
    String address;
    String city;
    String state;
    String country;
    String pincode;
    String mobile;
    int userId;
    bool? deleteFlag;

    Datum({
        required this.id,
        required this.address,
        required this.city,
        required this.state,
        required this.country,
        required this.pincode,
        required this.mobile,
        required this.userId,
         this.deleteFlag,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        address: json["address"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
        pincode: json["pincode"],
        mobile: json["mobile"],
        userId: json["user_id"],
        deleteFlag: json["deleteFlag"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "address": address,
        "city": city,
        "state": state,
        "country": country,
        "pincode": pincode,
        "mobile": mobile,
        "user_id": userId,
        "deleteFlag": deleteFlag,
    };
}
