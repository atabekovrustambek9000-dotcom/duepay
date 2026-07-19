class ReferralResponseModel {
  bool? status;
  String? message;
  Ref? data;
  dynamic meta;

  ReferralResponseModel({this.status, this.message, this.data, this.meta});

  factory ReferralResponseModel.fromJson(Map<String, dynamic> json) =>
      ReferralResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Ref.fromJson(json["data"]),
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta,
  };
}

class Ref {
  String? bonus;
  String? referralCode;
  int? countDown;
  List<Rule>? rules;

  Ref({this.bonus, this.referralCode, this.countDown, this.rules});

  factory Ref.fromJson(Map<String, dynamic> json) => Ref(
    bonus: json["bonus"],
    referralCode: json["referral_code"],
    countDown: json["count_down"],
    rules: json["rules"] == null
        ? []
        : List<Rule>.from(json["rules"]!.map((x) => Rule.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "bonus": bonus,
    "referral_code": referralCode,
    "count_down": countDown,
    "rules": rules == null
        ? []
        : List<dynamic>.from(rules!.map((x) => x.toJson())),
  };
}

class Rule {
  String? icon;
  String? rule;

  Rule({this.icon, this.rule});

  factory Rule.fromJson(Map<String, dynamic> json) =>
      Rule(icon: json["icon"], rule: json["rule"]);

  Map<String, dynamic> toJson() => {"icon": icon, "rule": rule};
}
