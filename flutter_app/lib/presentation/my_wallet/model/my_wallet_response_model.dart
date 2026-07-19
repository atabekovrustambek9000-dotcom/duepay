import '../../all_transaction/model/all_transaction_response_model.dart';

class MyWalletResponseModel {
  bool? status;
  String? message;
  Data? data;
  Meta? meta;
  int? statusCode;

  MyWalletResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory MyWalletResponseModel.fromJson(Map<String, dynamic> json) =>
      MyWalletResponseModel(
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
  String? balance;
  List<Transaction>? transactions;

  Data({this.balance, this.transactions});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    balance: json["balance"],
    transactions: json["transactions"] == null
        ? []
        : List<Transaction>.from(
            json["transactions"]!.map((x) => Transaction.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "balance": balance,
    "transactions": transactions == null
        ? []
        : List<dynamic>.from(transactions!.map((x) => x.toJson())),
  };
}
