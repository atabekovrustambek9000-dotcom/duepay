class AddMoneyResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;

  AddMoneyResponseModel({this.status, this.message, this.data, this.meta});

  factory AddMoneyResponseModel.fromJson(Map<String, dynamic> json) =>
      AddMoneyResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta,
  };
}

class Data {
  Transaction? transaction;
  Gateway? gateway;

  Data({this.transaction, this.gateway});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    transaction: json["transaction"] == null
        ? null
        : Transaction.fromJson(json["transaction"]),
    gateway: json["gateway"] == null ? null : Gateway.fromJson(json["gateway"]),
  );

  Map<String, dynamic> toJson() => {
    "transaction": transaction?.toJson(),
    "gateway": gateway?.toJson(),
  };
}

class Gateway {
  bool? isRedirect;
  dynamic redirectUrl;

  Gateway({this.isRedirect, this.redirectUrl});

  factory Gateway.fromJson(Map<String, dynamic> json) => Gateway(
    isRedirect: json["is_redirect"],
    redirectUrl: json["redirect_url"],
  );

  Map<String, dynamic> toJson() => {
    "is_redirect": isRedirect,
    "redirect_url": redirectUrl,
  };
}

class Transaction {
  int? userId;
  dynamic fromUserId;
  String? fromModel;
  String? tnx;
  String? description;
  double? amount;
  String? type;
  double? charge;
  double? finalAmount;
  String? method;
  String? payCurrency;
  double? payAmount;
  String? manualFieldData;
  String? approvalCause;
  dynamic targetId;
  dynamic targetType;
  bool? isLevel;
  dynamic planId;
  String? status;
  String? updatedAt;
  String? createdAt;
  int? id;
  String? day;

  Transaction({
    this.userId,
    this.fromUserId,
    this.fromModel,
    this.tnx,
    this.description,
    this.amount,
    this.type,
    this.charge,
    this.finalAmount,
    this.method,
    this.payCurrency,
    this.payAmount,
    this.manualFieldData,
    this.approvalCause,
    this.targetId,
    this.targetType,
    this.isLevel,
    this.planId,
    this.status,
    this.updatedAt,
    this.createdAt,
    this.id,
    this.day,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
    userId: json["user_id"],
    fromUserId: json["from_user_id"],
    fromModel: json["from_model"],
    tnx: json["tnx"],
    description: json["description"],
    amount: json["amount"],
    type: json["type"],
    charge: json["charge"],
    finalAmount: json["final_amount"],
    method: json["method"],
    payCurrency: json["pay_currency"],
    payAmount: json["pay_amount"],
    manualFieldData: json["manual_field_data"],
    approvalCause: json["approval_cause"],
    targetId: json["target_id"],
    targetType: json["target_type"],
    isLevel: json["is_level"],
    planId: json["plan_id"],
    status: json["status"],
    updatedAt: json["updated_at"],
    createdAt: json["created_at"],
    id: json["id"],
    day: json["day"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "from_user_id": fromUserId,
    "from_model": fromModel,
    "tnx": tnx,
    "description": description,
    "amount": amount,
    "type": type,
    "charge": charge,
    "final_amount": finalAmount,
    "method": method,
    "pay_currency": payCurrency,
    "pay_amount": payAmount,
    "manual_field_data": manualFieldData,
    "approval_cause": approvalCause,
    "target_id": targetId,
    "target_type": targetType,
    "is_level": isLevel,
    "plan_id": planId,
    "status": status,
    "updated_at": updatedAt,
    "created_at": createdAt,
    "id": id,
    "day": day,
  };
}
