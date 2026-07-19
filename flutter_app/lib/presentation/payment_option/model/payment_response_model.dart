class PaymentResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;
  int? statusCode;

  PaymentResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory PaymentResponseModel.fromJson(Map<String, dynamic> json) =>
      PaymentResponseModel(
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
  Order? order;
  String? paymentUrl;

  Data({this.order, this.paymentUrl});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    order: json["order"] == null ? null : Order.fromJson(json["order"]),
    paymentUrl: json["payment_url"],
  );

  Map<String, dynamic> toJson() => {
    "order": order?.toJson(),
    "payment_url": paymentUrl,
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
  dynamic totalInstallments;
  dynamic paidInstallments;
  double? bnplUpfrontAmount;
  ShippingAddress? shippingAddress;
  String? orderDate;
  String? currency;
  List<Item>? items;
  String? createdAt;
  dynamic deliveredAt;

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
    this.shippingAddress,
    this.orderDate,
    this.currency,
    this.items,
    this.createdAt,
    this.deliveredAt,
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
    shippingAddress: json["shipping_address"] == null
        ? null
        : ShippingAddress.fromJson(json["shipping_address"]),
    orderDate: json["order_date"],
    currency: json["currency"],
    items: json["items"] == null
        ? []
        : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
    createdAt: json["created_at"],
    deliveredAt: json["delivered_at"],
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
    "shipping_address": shippingAddress?.toJson(),
    "order_date": orderDate,
    "currency": currency,
    "items": items == null
        ? []
        : List<dynamic>.from(items!.map((x) => x.toJson())),
    "created_at": createdAt,
    "delivered_at": deliveredAt,
  };
}

class Item {
  int? id;
  int? listingId;
  String? productName;
  String? productImage;
  String? productType;
  int? sellerId;
  String? sellerName;
  String? category;
  bool? isTopup;
  int? quantity;
  String? orgUnitPrice;
  String? unitPrice;
  String? totalPrice;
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
    "status": status,
  };
}

class ShippingAddress {
  String? fullName;
  String? email;
  String? password;
  String? country;
  String? phone;
  String? state;
  String? city;
  String? address;

  ShippingAddress({
    this.fullName,
    this.email,
    this.password,
    this.country,
    this.phone,
    this.state,
    this.city,
    this.address,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) =>
      ShippingAddress(
        fullName: json["full_name"],
        email: json["email"],
        password: json["password"],
        country: json["country"],
        phone: json["phone"],
        state: json["state"],
        city: json["city"],
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "email": email,
    "password": password,
    "country": country,
    "phone": phone,
    "state": state,
    "city": city,
    "address": address,
  };
}
