import '../../my_order/model/all_order_response_model.dart';

class BnplPaymentSuccessResponseModel {
    bool? status;
    String? message;
    Data? data;
    dynamic meta;
    int? statusCode;

    BnplPaymentSuccessResponseModel({
        this.status,
        this.message,
        this.data,
        this.meta,
        this.statusCode,
    });

    factory BnplPaymentSuccessResponseModel.fromJson(Map<String, dynamic> json) => BnplPaymentSuccessResponseModel(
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
    dynamic paymentUrl;

    Data({
        this.order,
        this.paymentUrl,
    });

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
    int? totalInstallments;
    int? paidInstallments;
    double? bnplUpfrontAmount;
    BnplDetails? bnplDetails;
    ShippingAddress? shippingAddress;
    String? orderDate;
    String? currency;
    List<Item>? items;
    String? createdAt;
    String? deliveredAt;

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
        bnplDetails: json["bnpl_details"] == null ? null : BnplDetails.fromJson(json["bnpl_details"]),
        shippingAddress: json["shipping_address"] == null ? null : ShippingAddress.fromJson(json["shipping_address"]),
        orderDate: json["order_date"],
        currency: json["currency"],
        items: json["items"] == null ? [] : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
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
        "bnpl_details": bnplDetails?.toJson(),
        "shipping_address": shippingAddress?.toJson(),
        "order_date": orderDate,
        "currency": currency,
        "items": items == null ? [] : List<dynamic>.from(items!.map((x) => x.toJson())),
        "created_at": createdAt,
        "delivered_at": deliveredAt,
    };
}

class BnplDetails {
    int? id;
    int? orderId;
    int? orderItemId;
    int? creditLimitSplitId;
    double? totalItemAmount;
    double? initialPaidAmount;
    double? finalAmountToPay;
    double? remainingDueAmount;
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
        this.initialPaidAmount,
        this.finalAmountToPay,
        this.remainingDueAmount,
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
        initialPaidAmount: json["initial_paid_amount"],
        finalAmountToPay: json["final_amount_to_pay"]?.toDouble(),
        remainingDueAmount: json["remaining_due_amount"]?.toDouble(),
        totalSplit: json["total_split"],
        paymentIntervalAmount: json["payment_interval_amount"],
        paymentIntervalType: json["payment_interval_type"],
        interestRateAmount: json["interest_rate_amount"],
        interestRateType: json["interest_rate_type"],
        delayFineAmount: json["delay_fine_amount"],
        delayFineType: json["delay_fine_type"],
        status: json["status"],
        installments: json["installments"] == null ? [] : List<Installment>.from(json["installments"]!.map((x) => Installment.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "order_item_id": orderItemId,
        "credit_limit_split_id": creditLimitSplitId,
        "total_item_amount": totalItemAmount,
        "initial_paid_amount": initialPaidAmount,
        "final_amount_to_pay": finalAmountToPay,
        "remaining_due_amount": remainingDueAmount,
        "total_split": totalSplit,
        "payment_interval_amount": paymentIntervalAmount,
        "payment_interval_type": paymentIntervalType,
        "interest_rate_amount": interestRateAmount,
        "interest_rate_type": interestRateType,
        "delay_fine_amount": delayFineAmount,
        "delay_fine_type": delayFineType,
        "status": status,
        "installments": installments == null ? [] : List<dynamic>.from(installments!.map((x) => x.toJson())),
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
    String? phone;
    String? state;
    String? city;
    String? address;

    ShippingAddress({
        this.fullName,
        this.phone,
        this.state,
        this.city,
        this.address,
    });

    factory ShippingAddress.fromJson(Map<String, dynamic> json) => ShippingAddress(
        fullName: json["full_name"],
        phone: json["phone"],
        state: json["state"],
        city: json["city"],
        address: json["address"],
    );

    Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "phone": phone,
        "state": state,
        "city": city,
        "address": address,
    };
}
