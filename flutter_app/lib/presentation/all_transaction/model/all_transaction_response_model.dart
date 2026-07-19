class AllTransactionResponseModel {
  bool? status;
  String? message;
  Data? data;
  Meta? meta;
  int? statusCode;

  AllTransactionResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory AllTransactionResponseModel.fromJson(Map<String, dynamic> json) =>
      AllTransactionResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        statusCode: json["status_code"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta?.toJson(),
    "status_code": statusCode,
  };
}

class Data {
  List<Transaction>? transactions;

  Data({this.transactions});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    transactions: json["transactions"] == null
        ? []
        : List<Transaction>.from(
            json["transactions"]!.map((x) => Transaction.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "transactions": transactions == null
        ? []
        : List<dynamic>.from(transactions!.map((x) => x.toJson())),
  };
}

class Transaction {
  int? id;
  String? tnx;
  String? description;
  String? amount;
  String? charge;
  String? finalAmount;
  String? orderItemName;
  String? type;
  String? status;
  String? method;
  String? payCurrency;
  String? payAmount;
  int? orderId;
  String? createdAt;
  String? day;

  Transaction({
    this.id,
    this.tnx,
    this.description,
    this.amount,
    this.charge,
    this.finalAmount,
    this.orderItemName,
    this.type,
    this.status,
    this.method,
    this.payCurrency,
    this.payAmount,
    this.orderId,
    this.createdAt,
    this.day,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
    id: json["id"],
    tnx: json["tnx"],
    description: json["description"],
    amount: json["amount"],
    charge: json["charge"],
    finalAmount: json["final_amount"],
    orderItemName: json["order_items_name"],
    type: json["type"],
    status: json["status"],
    method: json["method"],
    payCurrency: json["pay_currency"],
    payAmount: json["pay_amount"],
    orderId: json["order_id"],
    createdAt: json["created_at"],
    day: json["day"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "tnx": tnx,
    "description": description,
    "amount": amount,
    "charge": charge,
    "final_amount": finalAmount,
    "order_items_name": orderItemName,
    "type": type,
    "status": status,
    "method": method,
    "pay_currency": payCurrency,
    "pay_amount": payAmount,
    "order_id": orderId,
    "created_at": createdAt,
    "day": day,
  };
}

class Meta {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  Meta({this.currentPage, this.lastPage, this.perPage, this.total});

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    lastPage: json["last_page"],
    perPage: json["per_page"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "last_page": lastPage,
    "per_page": perPage,
    "total": total,
  };
}
