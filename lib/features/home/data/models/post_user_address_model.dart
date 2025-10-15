
import 'dart:convert';

CreateUserAddressModel postUserAddressFromJson(String str) => CreateUserAddressModel.fromJson(json.decode(str));

String postUserAddressToJson(CreateUserAddressModel data) => json.encode(data.toJson());

class CreateUserAddressModel {
    String address;
    String city;
    String state;
    String country;
    String pincode;
    String userId;
    String mobile;

    CreateUserAddressModel({
        required this.address,
        required this.city,
        required this.state,
        required this.country,
        required this.pincode,
        required this.userId,
        required this.mobile,
    });

    factory CreateUserAddressModel.fromJson(Map<String, dynamic> json) => CreateUserAddressModel(
        address: json["address"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
        pincode: json["pincode"],
        userId: json["user_id"],
        mobile: json["mobile"],
    );

    Map<String, dynamic> toJson() => {
        "address": address,
        "city": city,
        "state": state,
        "country": country,
        "pincode": pincode,
        "user_id": userId,
        "mobile": mobile,
    };
}
