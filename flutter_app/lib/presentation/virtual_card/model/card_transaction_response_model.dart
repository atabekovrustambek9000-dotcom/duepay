import '../../all_transaction/model/all_transaction_response_model.dart';

class CardTransactionResponseModel {
  bool? status;
  String? message;
  Data? data;
  Meta? meta;
  int? statusCode;

  CardTransactionResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory CardTransactionResponseModel.fromJson(Map<String, dynamic> json) =>
      CardTransactionResponseModel(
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
  bool? hasCard;
  String? rejectionReason;
  String? lastCardApplicationStatus;
  Cards? cards;
  CreditBalance? creditBalance;
  List<Transaction>? transactions;

  Data({
    this.hasCard,
    this.rejectionReason,
    this.lastCardApplicationStatus,
    this.cards,
    this.creditBalance,
    this.transactions,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    hasCard: json["has_card"],
    rejectionReason: json["rejection_reason"],
    lastCardApplicationStatus: json["last_card_application_status"],
    cards: json["cards"] == null ? null : Cards.fromJson(json["cards"]),
    creditBalance: json["credit_balance"] == null
        ? null
        : CreditBalance.fromJson(json["credit_balance"]),
    transactions: json["transactions"] == null
        ? []
        : List<Transaction>.from(
            json["transactions"]!.map((x) => Transaction.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "has_card": hasCard,
    "rejection_reason": rejectionReason,
    "last_card_application_status": lastCardApplicationStatus,
    "cards": cards?.toJson(),
    "credit_balance": creditBalance?.toJson(),
    "transactions": transactions == null
        ? []
        : List<dynamic>.from(transactions!.map((x) => x.toJson())),
  };
}

class CreditBalance {
  String? creditLimitAmount;
  String? usedCreditLimitAmount;
  String? remainingCreditLimitAmount;

  CreditBalance({
    this.creditLimitAmount,
    this.usedCreditLimitAmount,
    this.remainingCreditLimitAmount,
  });

  factory CreditBalance.fromJson(Map<String, dynamic> json) => CreditBalance(
    creditLimitAmount: json["credit_limit_amount"],
    usedCreditLimitAmount: json["used_credit_limit_amount"],
    remainingCreditLimitAmount: json["remaining_credit_limit_amount"],
  );

  Map<String, dynamic> toJson() => {
    "credit_limit_amount": creditLimitAmount,
    "used_credit_limit_amount": usedCreditLimitAmount,
    "remaining_credit_limit_amount": remainingCreditLimitAmount,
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

class Cards {
  int? id;
  String? cardId;
  String? currency;
  String? type;
  String? status;
  String? amount;
  String? lastFourDigits;
  int? expirationMonth;
  int? expirationYear;
  String? cardNumber;
  String? cvv;
  String? createdAt;

  Cards({
    this.id,
    this.cardId,
    this.currency,
    this.type,
    this.status,
    this.amount,
    this.lastFourDigits,
    this.expirationMonth,
    this.expirationYear,
    this.cardNumber,
    this.cvv,
    this.createdAt,
  });

  factory Cards.fromJson(Map<String, dynamic> json) => Cards(
    id: json["id"],
    cardId: json["card_id"],
    currency: json["currency"],
    type: json["type"],
    status: json["status"],
    amount: json["amount"],
    lastFourDigits: json["last_four_digits"],
    expirationMonth: json["expiration_month"],
    expirationYear: json["expiration_year"],
    cardNumber: json["card_number"],
    cvv: json["cvv"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "card_id": cardId,
    "currency": currency,
    "type": type,
    "status": status,
    "amount": amount,
    "last_four_digits": lastFourDigits,
    "expiration_month": expirationMonth,
    "expiration_year": expirationYear,
    "card_number": cardNumber,
    "cvv": cvv,
    "created_at": createdAt,
  };
}
