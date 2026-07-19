class SplitResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;

  SplitResponseModel({this.status, this.message, this.data, this.meta});

  factory SplitResponseModel.fromJson(Map<String, dynamic> json) =>
      SplitResponseModel(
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
  double? amount;
  String? currencySymbol;
  List<Split>? splits;
  int? maxSplit;

  Data({this.amount, this.currencySymbol, this.splits, this.maxSplit});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    amount: json["amount"],
    currencySymbol: json["currency_symbol"],
    splits: json["splits"] == null
        ? []
        : List<Split>.from(json["splits"]!.map((x) => Split.fromJson(x))),
    maxSplit: json["max_split"],
  );

  Map<String, dynamic> toJson() => {
    "amount": amount,
    "currency_symbol": currencySymbol,
    "splits": splits == null
        ? []
        : List<dynamic>.from(splits!.map((x) => x.toJson())),
    "max_split": maxSplit,
  };
}

class Split {
  int? id;
  String? headerText;
  String? interestText;
  String? amountText;
  String? planText;
  String? subtitle;
  bool? alwaysInterestFree;
  double? installmentAmount;
  double? totalFees;
  double? totalPayable;
  double? upfrontAmount;
  double? financedAmount;
  List<Installment>? installments;

  Split({
    this.id,
    this.headerText,
    this.interestText,
    this.amountText,
    this.planText,
    this.subtitle,
    this.alwaysInterestFree,
    this.installmentAmount,
    this.totalFees,
    this.totalPayable,
    this.upfrontAmount,
    this.financedAmount,
    this.installments,
  });

  factory Split.fromJson(Map<String, dynamic> json) => Split(
    id: json["id"],
    headerText: json["header_text"],
    interestText: json["interest_text"],
    amountText: json["amount_text"],
    planText: json["plan_text"],
    subtitle: json["subtitle"],
    alwaysInterestFree: json["always_interest_free"],
    installmentAmount: json["installment_amount"]?.toDouble(),
    totalFees: json["total_fees"]?.toDouble(),
    totalPayable: json["total_payable"]?.toDouble(),
    upfrontAmount: json["upfront_amount"],
    financedAmount: json["financed_amount"],
    installments: json["installments"] == null
        ? []
        : List<Installment>.from(
            json["installments"]!.map((x) => Installment.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "header_text": headerText,
    "interest_text": interestText,
    "amount_text": amountText,
    "plan_text": planText,
    "subtitle": subtitle,
    "always_interest_free": alwaysInterestFree,
    "installment_amount": installmentAmount,
    "total_fees": totalFees,
    "total_payable": totalPayable,
    "upfront_amount": upfrontAmount,
    "financed_amount": financedAmount,
    "installments": installments == null
        ? []
        : List<dynamic>.from(installments!.map((x) => x.toJson())),
  };
}

class Installment {
  int? installmentNo;
  String? title;
  bool? isUpfront;
  String? status;
  double? principalAmount;
  double? interestAmount;
  double? totalDueAmount;
  String? dueAt;
  String? displayDueDate;

  Installment({
    this.installmentNo,
    this.title,
    this.isUpfront,
    this.status,
    this.principalAmount,
    this.interestAmount,
    this.totalDueAmount,
    this.dueAt,
    this.displayDueDate,
  });

  factory Installment.fromJson(Map<String, dynamic> json) => Installment(
    installmentNo: json["installment_no"],
    title: json["title"],
    isUpfront: json["is_upfront"],
    status: json["status"],
    principalAmount: json["principal_amount"]?.toDouble(),
    interestAmount: json["interest_amount"]?.toDouble(),
    totalDueAmount: json["total_due_amount"]?.toDouble(),
    dueAt: json["due_at"],
    displayDueDate: json["display_due_date"],
  );

  Map<String, dynamic> toJson() => {
    "installment_no": installmentNo,
    "title": title,
    "is_upfront": isUpfront,
    "status": status,
    "principal_amount": principalAmount,
    "interest_amount": interestAmount,
    "total_due_amount": totalDueAmount,
    "due_at": dueAt,
    "display_due_date": displayDueDate,
  };
}
