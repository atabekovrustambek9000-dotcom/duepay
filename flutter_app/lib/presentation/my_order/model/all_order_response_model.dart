class AllOrderResponseModel {
  bool? status;
  String? message;
  List<Order>? data;
  Meta? meta;
  int? statusCode;

  AllOrderResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory AllOrderResponseModel.fromJson(Map<String, dynamic> json) =>
      AllOrderResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Order>.from(json["data"]!.map((x) => Order.fromJson(x))),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        statusCode: json["status_code"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta?.toJson(),
    "status_code": statusCode,
  };
}

class Order {
  int? id;
  int? orderNumber;
  String? shippingChargeType;
  String? status;
  String? paymentStatus;
  bool? isBnpl;
  bool? isActiveBnpl;
  int? totalInstallments;
  int? paidInstallments;
  double? bnplUpfrontAmount;
  BnplDetails? bnplDetails;
  dynamic shippingAddress;
  String? orderDate;
  String? currency;
  List<Item>? items;
  String? productName;
  String? createdAt;

  Order({
    this.id,
    this.orderNumber,
    this.shippingChargeType,
    this.status,
    this.paymentStatus,
    this.isBnpl,
    this.isActiveBnpl,
    this.totalInstallments,
    this.paidInstallments,
    this.bnplUpfrontAmount,
    this.bnplDetails,
    this.shippingAddress,
    this.orderDate,
    this.currency,
    this.items,
    this.productName,
    this.createdAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json["id"],
    orderNumber: json["order_number"],
    shippingChargeType: json["shipping_charge_type"],
    status: json["status"],
    paymentStatus: json["payment_status"],
    isBnpl: json["is_bnpl"],
    isActiveBnpl: json["is_active_bnpl"],
    totalInstallments: json["total_installments"],
    paidInstallments: json["paid_installments"],
    bnplUpfrontAmount: json["bnpl_upfront_amount"],
    bnplDetails: json["bnpl_details"] == null
        ? null
        : BnplDetails.fromJson(json["bnpl_details"]),
    shippingAddress: json["shipping_address"],
    orderDate: json["order_date"],
    currency: json["currency"],
    items: json["items"] == null
        ? []
        : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
    productName: json["products_name"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_number": orderNumber,
    "shipping_charge_type": shippingChargeType,
    "status": status,
    "payment_status": paymentStatus,
    "is_bnpl": isBnpl,
    "is_active_bnpl": isActiveBnpl,
    "total_installments": totalInstallments,
    "paid_installments": paidInstallments,
    "bnpl_upfront_amount": bnplUpfrontAmount,
    "bnpl_details": bnplDetails?.toJson(),
    "shipping_address": shippingAddress,
    "order_date": orderDate,
    "currency": currency,
    "items": items == null
        ? []
        : List<dynamic>.from(items!.map((x) => x.toJson())),
    "products_name": productName,
    "created_at": createdAt,
  };
}

class BnplDetails {
  int? id;
  int? orderId;
  int? orderItemId;
  int? creditLimitSplitId;
  double? totalItemAmount;
  double? upfrontAmount;
  double? financedAmount;
  double? outstandingAmount;
  int? totalSplit;
  int? paymentIntervalAmount;
  String? paymentIntervalType;
  double? interestRateAmount;
  String? interestRateType;
  double? delayFineAmount;
  String? delayFineType;
  String? status;
  List<Installment>? installments;

  BnplDetails({
    this.id,
    this.orderId,
    this.orderItemId,
    this.creditLimitSplitId,
    this.totalItemAmount,
    this.upfrontAmount,
    this.financedAmount,
    this.outstandingAmount,
    this.totalSplit,
    this.paymentIntervalAmount,
    this.paymentIntervalType,
    this.interestRateAmount,
    this.interestRateType,
    this.delayFineAmount,
    this.delayFineType,
    this.status,
    this.installments,
  });

  factory BnplDetails.fromJson(Map<String, dynamic> json) => BnplDetails(
    id: json["id"],
    orderId: json["order_id"],
    orderItemId: json["order_item_id"],
    creditLimitSplitId: json["credit_limit_split_id"],
    totalItemAmount: json["total_item_amount"]?.toDouble(),
    upfrontAmount: json["upfront_amount"],
    financedAmount: json["financed_amount"]?.toDouble(),
    outstandingAmount: json["outstanding_amount"]?.toDouble(),
    totalSplit: json["total_split"],
    paymentIntervalAmount: json["payment_interval_amount"],
    paymentIntervalType: json["payment_interval_type"],
    interestRateAmount: json["interest_rate_amount"],
    interestRateType: json["interest_rate_type"],
    delayFineAmount: json["delay_fine_amount"],
    delayFineType: json["delay_fine_type"],
    status: json["status"],
    installments: json["installments"] == null
        ? []
        : List<Installment>.from(
            json["installments"]!.map((x) => Installment.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "order_item_id": orderItemId,
    "credit_limit_split_id": creditLimitSplitId,
    "total_item_amount": totalItemAmount,
    "upfront_amount": upfrontAmount,
    "financed_amount": financedAmount,
    "outstanding_amount": outstandingAmount,
    "total_split": totalSplit,
    "payment_interval_amount": paymentIntervalAmount,
    "payment_interval_type": paymentIntervalType,
    "interest_rate_amount": interestRateAmount,
    "interest_rate_type": interestRateType,
    "delay_fine_amount": delayFineAmount,
    "delay_fine_type": delayFineType,
    "status": status,
    "installments": installments == null
        ? []
        : List<dynamic>.from(installments!.map((x) => x.toJson())),
  };
}

class Installment {
  int? id;
  int? installmentNo;
  double? principalAmount;
  double? interestAmount;
  double? lateFeeAmount;
  double? totalDueAmount;
  double? paidAmount;
  double? dueAmount;
  String? status;
  String? dueAt;
  String? paidAt;

  Installment({
    this.id,
    this.installmentNo,
    this.principalAmount,
    this.interestAmount,
    this.lateFeeAmount,
    this.totalDueAmount,
    this.paidAmount,
    this.dueAmount,
    this.status,
    this.dueAt,
    this.paidAt,
  });

  factory Installment.fromJson(Map<String, dynamic> json) => Installment(
    id: json["id"],
    installmentNo: json["installment_no"],
    principalAmount: json["principal_amount"]?.toDouble(),
    interestAmount: json["interest_amount"],
    lateFeeAmount: json["late_fee_amount"],
    totalDueAmount: json["total_due_amount"]?.toDouble(),
    paidAmount: json["paid_amount"]?.toDouble(),
    dueAmount: json["due_amount"]?.toDouble(),
    status: json["status"],
    dueAt: json["due_at"],
    paidAt: json["paid_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "installment_no": installmentNo,
    "principal_amount": principalAmount,
    "interest_amount": interestAmount,
    "late_fee_amount": lateFeeAmount,
    "total_due_amount": totalDueAmount,
    "paid_amount": paidAmount,
    "due_amount": dueAmount,
    "status": status,
    "due_at": dueAt,
    "paid_at": paidAt,
  };
}

class Item {
  int? id;
  int? listingId;
  String? productName;
  dynamic productImage;
  String? productType;
  int? sellerId;
  String? sellerName;
  String? category;
  bool? isTopup;
  int? quantity;
  String? orgUnitPrice;
  String? unitPrice;
  String? totalPrice;
  List<SelectedAttribute>? selectedAttributes;
  String? status;

  Item({
    this.id,
    this.listingId,
    this.productName,
    this.productImage,
    this.productType,
    this.sellerId,
    this.sellerName,
    this.category,
    this.isTopup,
    this.quantity,
    this.orgUnitPrice,
    this.unitPrice,
    this.totalPrice,
    this.selectedAttributes,
    this.status,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    id: json["id"],
    listingId: json["listing_id"],
    productName: json["product_name"],
    productImage: json["product_image"],
    productType: json["product_type"],
    sellerId: json["seller_id"],
    sellerName: json["seller_name"],
    category: json["category"],
    isTopup: json["is_topup"],
    quantity: json["quantity"],
    orgUnitPrice: json["org_unit_price"],
    unitPrice: json["unit_price"],
    totalPrice: json["total_price"],
    selectedAttributes: json["selected_attributes"] == null
        ? []
        : List<SelectedAttribute>.from(
            json["selected_attributes"]!.map(
              (x) => SelectedAttribute.fromJson(x),
            ),
          ),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "listing_id": listingId,
    "product_name": productName,
    "product_image": productImage,
    "product_type": productType,
    "seller_id": sellerId,
    "seller_name": sellerName,
    "category": category,
    "is_topup": isTopup,
    "quantity": quantity,
    "org_unit_price": orgUnitPrice,
    "unit_price": unitPrice,
    "total_price": totalPrice,
    "selected_attributes": selectedAttributes == null
        ? []
        : List<dynamic>.from(selectedAttributes!.map((x) => x.toJson())),
    "status": status,
  };
}

class SelectedAttribute {
  int? id;
  int? qty;
  String? group;
  String? label;
  String? price;
  String? discountType;
  String? discountAmount;
  String? priceBeforeDiscount;

  SelectedAttribute({
    this.id,
    this.qty,
    this.group,
    this.label,
    this.price,
    this.discountType,
    this.discountAmount,
    this.priceBeforeDiscount,
  });

  factory SelectedAttribute.fromJson(Map<String, dynamic> json) =>
      SelectedAttribute(
        id: json["id"],
        qty: json["qty"],
        group: json["group"],
        label: json["label"],
        price: json["price"],
        discountType: json["discount_type"],
        discountAmount: json["discount_amount"],
        priceBeforeDiscount: json["price_before_discount"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "qty": qty,
    "group": group,
    "label": label,
    "price": price,
    "discount_type": discountType,
    "discount_amount": discountAmount,
    "price_before_discount": priceBeforeDiscount,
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
