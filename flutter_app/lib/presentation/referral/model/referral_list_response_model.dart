class ReferralListResponseModel {
  bool? status;
  String? message;
  List<ReferHistory>? data;
  dynamic meta;

  ReferralListResponseModel({this.status, this.message, this.data, this.meta});

  factory ReferralListResponseModel.fromJson(Map<String, dynamic> json) =>
      ReferralListResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<ReferHistory>.from(
                json["data"]!.map((x) => ReferHistory.fromJson(x)),
              ),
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

class ReferHistory {
  int? id;
  String? avatar;
  String? email;
  String? createdAt;
  String? fullName;
  int? status;
  String? referralProfit;

  ReferHistory({
    this.id,
    this.avatar,
    this.email,
    this.createdAt,
    this.fullName,
    this.status,
    this.referralProfit,
  });

  factory ReferHistory.fromJson(Map<String, dynamic> json) => ReferHistory(
    id: json["id"],
    avatar: json["avatar"],
    email: json["email"],
    createdAt: json["created_at"],
    fullName: json["full_name"],
    status: json["status"],
    referralProfit: json["referral_profit"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "avatar": avatar,
    "email": email,
    "created_at": createdAt,
    "full_name": fullName,
    "status": status,
    "referral_profit": referralProfit,
  };
}
