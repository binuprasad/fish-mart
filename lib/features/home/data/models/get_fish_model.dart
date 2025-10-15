
import 'dart:convert';

GetFishResponseModel getFishResponseModelFromJson(String str) => GetFishResponseModel.fromJson(json.decode(str));

String getFishResponseModelToJson(GetFishResponseModel data) => json.encode(data.toJson());

class GetFishResponseModel {
    int statusCode;
    bool success;
    String message;
    List<Datum> data;

    GetFishResponseModel({
        required this.statusCode,
        required this.success,
        required this.message,
        required this.data,
    });

    factory GetFishResponseModel.fromJson(Map<String, dynamic> json) => GetFishResponseModel(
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
    String name;
    int price;
    String description;
    List<String> productImages;
    String categoryId;
    CategoryName categoryName;

    Datum({
        required this.id,
        required this.name,
        required this.price,
        required this.description,
        required this.productImages,
        required this.categoryId,
        required this.categoryName,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        description: json["description"],
        productImages: List<String>.from(json["product_images"].map((x) => x)),
        categoryId: json["category_id"],
        categoryName: categoryNameValues.map[json["category_name"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "description": description,
        "product_images": List<dynamic>.from(productImages.map((x) => x)),
        "category_id": categoryId,
        "category_name": categoryNameValues.reverse[categoryName],
    };
}

enum CategoryName {
    BRACKISH_WATER,
    FRESH_WATER,
    MARINE,
    MEAT
}

final categoryNameValues = EnumValues({
    "BrackishWater": CategoryName.BRACKISH_WATER,
    "FreshWater": CategoryName.FRESH_WATER,
    "Marine": CategoryName.MARINE,
    "Meat": CategoryName.MEAT
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
