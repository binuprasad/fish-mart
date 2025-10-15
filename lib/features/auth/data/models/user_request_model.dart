

import 'dart:convert';

UserRequest userRequestFromJson(String str) => UserRequest.fromJson(json.decode(str));

String userRequestToJson(UserRequest data) => json.encode(data.toJson());

class UserRequest {
    String name;
    String firebaseUid;
    String phone;

    UserRequest({
        required this.name,
        required this.firebaseUid,
        required this.phone,
    });

    factory UserRequest.fromJson(Map<String, dynamic> json) => UserRequest(
        name: json["name"],
        firebaseUid: json["firebaseUid"],
        phone: json["phone"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "firebaseUid": firebaseUid,
        "phone": phone,
    };
}
