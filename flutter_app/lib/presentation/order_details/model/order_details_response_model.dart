import '../../my_order/model/all_order_response_model.dart';

class OrderDetailsResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;
  int? statusCode;

  OrderDetailsResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory OrderDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      OrderDetailsResponseModel(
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
  int? id;
  int? orderNumber;
  String? subtotal;
  String? discountAmount;
  String? shippingChargeAmount;
  String? shippingChargeType;
  String? finalShippingCharge;
  String? totalPrice;
  String? status;
  String? paymentStatus;
  bool? isBnpl;
  bool? isActiveBnpl;
  int? totalInstallments;
  int? paidInstallments;
  double? bnplUpfrontAmount;
  BnplDetails? bnplDetails;
  DeliveryInfo? deliveryInfo;
  ShippingAddress? shippingAddress;
  String? orderDate;
  String? currency;
  List<Item>? items;
  Transaction? transaction;
  String? createdAt;

  Data({
    this.id,
    this.orderNumber,
    this.subtotal,
    this.discountAmount,
    this.shippingChargeAmount,
    this.shippingChargeType,
    this.finalShippingCharge,
    this.totalPrice,
    this.status,
    this.paymentStatus,
    this.isBnpl,
    this.isActiveBnpl,
    this.totalInstallments,
    this.paidInstallments,
    this.bnplUpfrontAmount,
    this.bnplDetails,
    this.deliveryInfo,
    this.shippingAddress,
    this.orderDate,
    this.currency,
    this.items,
    this.transaction,
    this.createdAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    orderNumber: json["order_number"],
    subtotal: json["subtotal"],
    discountAmount: json["discount_amount"],
    shippingChargeAmount: json["shipping_charge_amount"],
    shippingChargeType: json["shipping_charge_type"],
    finalShippingCharge: json["final_shipping_charge"],
    totalPrice: json["total_price"],
    status: json["status"],
    paymentStatus: json["payment_status"],
    isBnpl: json["is_bnpl"],
    isActiveBnpl: json["is_active_bnpl"],
    totalInstallments: json["total_installments"],
    paidInstallments: json["paid_installments"],
    bnplUpfrontAmount: json["bnpl_upfront_amount"]?.toDouble(),
    bnplDetails: json["bnpl_details"] == null
        ? null
        : BnplDetails.fromJson(json["bnpl_details"]),
    deliveryInfo: json["delivery_info"] == null
        ? null
        : DeliveryInfo.fromJson(json["delivery_info"]),
    shippingAddress: json["shipping_address"] == null
        ? null
        : ShippingAddress.fromJson(json["shipping_address"]),
    orderDate: json["order_date"],
    currency: json["currency"],
    items: json["items"] == null
        ? []
        : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
    transaction: json["transaction"] == null
        ? null
        : Transaction.fromJson(json["transaction"]),
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_number": orderNumber,
    "subtotal": subtotal,
    "discount_amount": discountAmount,
    "shipping_charge_amount": shippingChargeAmount,
    "shipping_charge_type": shippingChargeType,
    "final_shipping_charge": finalShippingCharge,
    "total_price": totalPrice,
    "status": status,
    "payment_status": paymentStatus,
    "is_bnpl": isBnpl,
    "is_active_bnpl": isActiveBnpl,
    "total_installments": totalInstallments,
    "paid_installments": paidInstallments,
    "bnpl_upfront_amount": bnplUpfrontAmount,
    "bnpl_details": bnplDetails?.toJson(),
    "delivery_info": deliveryInfo?.toJson(),
    "shipping_address": shippingAddress?.toJson(),
    "order_date": orderDate,
    "currency": currency,
    "items": items == null
        ? []
        : List<dynamic>.from(items!.map((x) => x.toJson())),
    "transaction": transaction?.toJson(),
    "created_at": createdAt,
  };
}

class DeliveryInfo {
  Courier? courier;
  DateTime? estimatedDeliveryFrom;
  DateTime? estimatedDeliveryTo;
  String? estimatedDelivery;
  String? trackingNumber;
  String? trackingLink;
  String? warehouseAddress;
  bool? showDeliveryDate;

  DeliveryInfo({
    this.courier,
    this.estimatedDeliveryFrom,
    this.estimatedDeliveryTo,
    this.estimatedDelivery,
    this.trackingNumber,
    this.trackingLink,
    this.warehouseAddress,
    this.showDeliveryDate,
  });

  factory DeliveryInfo.fromJson(Map<String, dynamic> json) => DeliveryInfo(
    courier: json["courier"] == null ? null : Courier.fromJson(json["courier"]),
    estimatedDeliveryFrom: json["estimated_delivery_from"] == null
        ? null
        : DateTime.parse(json["estimated_delivery_from"]),
    estimatedDeliveryTo: json["estimated_delivery_to"] == null
        ? null
        : DateTime.parse(json["estimated_delivery_to"]),
    estimatedDelivery: json["estimated_delivery"],
    trackingNumber: json["tracking_number"],
    trackingLink: json["tracking_link"],
    warehouseAddress: json["warehouse_address"],
    showDeliveryDate: json["show_delivery_date"],
  );

  Map<String, dynamic> toJson() => {
    "courier": courier?.toJson(),
    "estimated_delivery_from":
        "${estimatedDeliveryFrom!.year.toString().padLeft(4, '0')}-${estimatedDeliveryFrom!.month.toString().padLeft(2, '0')}-${estimatedDeliveryFrom!.day.toString().padLeft(2, '0')}",
    "estimated_delivery_to":
        "${estimatedDeliveryTo!.year.toString().padLeft(4, '0')}-${estimatedDeliveryTo!.month.toString().padLeft(2, '0')}-${estimatedDeliveryTo!.day.toString().padLeft(2, '0')}",
    "estimated_delivery": estimatedDelivery,
    "tracking_number": trackingNumber,
    "tracking_link": trackingLink,
    "warehouse_address": warehouseAddress,
    "show_delivery_date": showDeliveryDate,
  };
}

class Courier {
  int? id;
  String? name;
  String? logo;
  String? description;

  Courier({this.id, this.name, this.logo, this.description});

  factory Courier.fromJson(Map<String, dynamic> json) => Courier(
    id: json["id"],
    name: json["name"],
    logo: json["logo"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "logo": logo,
    "description": description,
  };
}

class Item {
  int? id;
  int? listingId;
  String? productName;
  dynamic productImage;
  String? productType;
  int? sellerId;
  dynamic sellerName;
  String? category;
  bool? isTopup;
  int? quantity;
  String? orgUnitPrice;
  String? unitPrice;
  String? totalPrice;
  List<SelectedAttribute>? selectedAttributes;
  String? status;
  int? deliveredItemsCount;
  List<DeliveredItem>? deliveredItems;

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
    this.deliveredItemsCount,
    this.deliveredItems,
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
    deliveredItemsCount: json["delivered_items_count"],
    deliveredItems: json["delivered_items"] == null
        ? []
        : List<DeliveredItem>.from(
            json["delivered_items"]!.map((x) => DeliveredItem.fromJson(x)),
          ),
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
    "delivered_items_count": deliveredItemsCount,
    "delivered_items": deliveredItems == null
        ? []
        : List<dynamic>.from(deliveredItems!.map((x) => x.toJson())),
  };
}

class DeliveredItem {
  int? id;
  int? listingId;
  String? data;
  int? orderId;
  int? isUsed;
  String? createdAt;
  String? updatedAt;

  DeliveredItem({
    this.id,
    this.listingId,
    this.data,
    this.orderId,
    this.isUsed,
    this.createdAt,
    this.updatedAt,
  });

  factory DeliveredItem.fromJson(Map<String, dynamic> json) => DeliveredItem(
    id: json["id"],
    listingId: json["listing_id"],
    data: json["data"],
    orderId: json["order_id"],
    isUsed: json["is_used"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "listing_id": listingId,
    "data": data,
    "order_id": orderId,
    "is_used": isUsed,
    "created_at": createdAt,
    "updated_at": updatedAt,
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

class Transaction {
  String? tnx;
  double? amount;
  String? charge;
  double? payAmount;
  String? payCurrency;
  String? method;
  String? status;

  Transaction({
    this.tnx,
    this.amount,
    this.charge,
    this.payAmount,
    this.payCurrency,
    this.method,
    this.status,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
    tnx: json["tnx"],
    amount: json["amount"]?.toDouble(),
    charge: json["charge"],
    payAmount: json["pay_amount"]?.toDouble(),
    payCurrency: json["pay_currency"],
    method: json["method"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "tnx": tnx,
    "amount": amount,
    "charge": charge,
    "pay_amount": payAmount,
    "pay_currency": payCurrency,
    "method": method,
    "status": status,
  };
}
