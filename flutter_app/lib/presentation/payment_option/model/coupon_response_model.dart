class CouponResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;
  int? statusCode;

  CouponResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory CouponResponseModel.fromJson(Map<String, dynamic> json) =>
      CouponResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        meta: json["meta"],
        statusCode: json["status_code"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta,
    "status_code": statusCode,
  };
}

class Data {
  int? id;
  String? code;
  String? image;
  String? discountType;
  String? discountValue;
  int? maxUseLimit;
  int? totalUsed;
  DateTime? expiresAt;
  bool? isValid;

  Data({
    this.id,
    this.code,
    this.image,
    this.discountType,
    this.discountValue,
    this.maxUseLimit,
    this.totalUsed,
    this.expiresAt,
    this.isValid,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    code: json["code"],
    image: json["image"],
    discountType: json["discount_type"],
    discountValue: json["discount_value"],
    maxUseLimit: json["max_use_limit"],
    totalUsed: json["total_used"],
    expiresAt: json["expires_at"] == null
        ? null
        : DateTime.parse(json["expires_at"]),
    isValid: json["is_valid"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "code": code,
    "image": image,
    "discount_type": discountType,
    "discount_value": discountValue,
    "max_use_limit": maxUseLimit,
    "total_used": totalUsed,
    "expires_at":
        "${expiresAt!.year.toString().padLeft(4, '0')}-${expiresAt!.month.toString().padLeft(2, '0')}-${expiresAt!.day.toString().padLeft(2, '0')}",
    "is_valid": isValid,
  };
}
