class ReferralTreeResponseModel {
  bool? status;
  String? message;
  Tree? data;
  dynamic meta;

  ReferralTreeResponseModel({this.status, this.message, this.data, this.meta});

  factory ReferralTreeResponseModel.fromJson(Map<String, dynamic> json) =>
      ReferralTreeResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Tree.fromJson(json["data"]),
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta,
  };
}

class Tree {
  int? id;
  String? avatar;
  String? fullName;
  int? status;
  String? referralProfit;
  String? createdAt;
  List<Tree>? referrals;

  Tree({
    this.id,
    this.avatar,
    this.fullName,
    this.status,
    this.referralProfit,
    this.createdAt,
    this.referrals,
  });

  factory Tree.fromJson(Map<String, dynamic> json) => Tree(
    id: json["id"],
    avatar: json["avatar"],
    fullName: json["full_name"],
    status: json["status"],
    referralProfit: json["referral_profit"],
    createdAt: json["created_at"],
    referrals: json["referrals"] == null
        ? []
        : List<Tree>.from(json["referrals"]!.map((x) => Tree.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "avatar": avatar,
    "full_name": fullName,
    "status": status,
    "referral_profit": referralProfit,
    "created_at": createdAt,
    "referrals": referrals == null
        ? []
        : List<dynamic>.from(referrals!.map((x) => x.toJson())),
  };
}
