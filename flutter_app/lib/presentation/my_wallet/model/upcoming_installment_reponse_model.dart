import 'package:xanzu/presentation/my_order/model/all_order_response_model.dart';

class UpcomingInstallmentResponseModel {
  bool? status;
  String? message;
  List<UpcomingOrderList>? upcomingOrders;
  Meta? meta;
  int? statusCode;

  UpcomingInstallmentResponseModel({
    this.status,
    this.message,
    this.upcomingOrders,
    this.meta,
    this.statusCode,
  });

  factory UpcomingInstallmentResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => UpcomingInstallmentResponseModel(
    status: json["status"],
    message: json["message"],
    upcomingOrders: json["data"] == null
        ? []
        : List<UpcomingOrderList>.from(
            json["data"]!.map((x) => UpcomingOrderList.fromJson(x)),
          ),
    meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
    statusCode: json["status_code"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": upcomingOrders == null
        ? []
        : List<dynamic>.from(upcomingOrders!.map((x) => x.toJson())),
    "meta": meta,
    "status_code": statusCode,
  };
}

class UpcomingOrderList {
  int? id;
  Order? order;
  String? installmentsLabel;
  String? dueAmount;
  String? dueAt;
  String? productName;

  UpcomingOrderList({
    this.id,
    this.order,
    this.installmentsLabel,
    this.dueAmount,
    this.dueAt,
    this.productName,
  });

  factory UpcomingOrderList.fromJson(Map<String, dynamic> json) =>
      UpcomingOrderList(
        id: json["id"],
        order: json["order"] == null ? null : Order.fromJson(json["order"]),
        installmentsLabel: json["installments_label"],
        dueAmount: json["due_amount"],
        dueAt: json["due_at"],
        productName: json["product_name"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order": order?.toJson(),
    "installments_label": installmentsLabel,
    "due_amount": dueAmount,
    "due_at": dueAt,
    "product_name": productName,
  };
}
