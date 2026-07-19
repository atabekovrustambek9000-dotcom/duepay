class ShippingAddressResponseModel {
  bool? status;
  String? message;
  List<Address>? data;
  dynamic meta;
  int? statusCode;

  ShippingAddressResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory ShippingAddressResponseModel.fromJson(Map<String, dynamic> json) =>
      ShippingAddressResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Address>.from(json["data"]!.map((x) => Address.fromJson(x))),
        meta: json["meta"],
        statusCode: json["status_code"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta,
    "status_code": statusCode,
  };
}

class Address {
  int? id;
  int? userId;
  bool? isDefault;
  String? type;
  String? fullName;
  String? phone;
  String? address;
  String? landmark;
  String? region;
  String? city;
  String? postalCode;
  String? createdAt;
  String? updatedAt;

  Address({
    this.id,
    this.userId,
    this.isDefault,
    this.type,
    this.fullName,
    this.phone,
    this.address,
    this.landmark,
    this.region,
    this.city,
    this.postalCode,
    this.createdAt,
    this.updatedAt,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    id: json["id"],
    userId: json["user_id"],
    isDefault: json["is_default"],
    type: json["type"],
    fullName: json["full_name"],
    phone: json["phone"],
    address: json["address"],
    landmark: json["landmark"],
    region: json["region"],
    city: json["city"],
    postalCode: json["postal_code"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "is_default": isDefault,
    "type": type,
    "full_name": fullName,
    "phone": phone,
    "address": address,
    "landmark": landmark,
    "region": region,
    "city": city,
    "postal_code": postalCode,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}
