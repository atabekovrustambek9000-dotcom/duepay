class KycHistoryResponseModel {
  bool? status;
  String? message;
  List<KycItem>? data;
  dynamic meta;

  KycHistoryResponseModel({this.status, this.message, this.data, this.meta});

  factory KycHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      KycHistoryResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<KycItem>.from(json["data"]!.map((x) => KycItem.fromJson(x))),
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta,
  };
}

class KycItem {
  int? id;
  int? userId;
  int? kycId;
  String? type;
  Map<String, dynamic>? data;
  String? message;
  int? isValid;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? icon;

  KycItem({
    this.id,
    this.userId,
    this.kycId,
    this.type,
    this.data,
    this.message,
    this.isValid,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.icon,
  });

  factory KycItem.fromJson(Map<String, dynamic> json) => KycItem(
    id: json["id"],
    userId: json["user_id"],
    kycId: json["kyc_id"],
    type: json["type"],
    data: json["data"] == null ? null : Map<String, dynamic>.from(json["data"]),
    message: json["message"],
    isValid: json["is_valid"],
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    icon: json["icon"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "kyc_id": kycId,
    "type": type,
    "data": data,
    "message": message,
    "is_valid": isValid,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "icon": icon,
  };
}
