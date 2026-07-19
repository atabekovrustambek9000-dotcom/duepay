class AddMoneyMethodResponseModel {
  bool? status;
  String? message;
  List<AddMoneyMethod>? data;
  dynamic meta;

  AddMoneyMethodResponseModel({this.status, this.message, this.data, this.meta});

  factory AddMoneyMethodResponseModel.fromJson(Map<String, dynamic> json) =>
     AddMoneyMethodResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<AddMoneyMethod>.from(
                json["data"]!.map((x) => AddMoneyMethod.fromJson(x)),
              ),
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta,
  };
}

class AddMoneyMethod {
  int? id;
  dynamic gatewayId;
  String? logo;
  String? name;
  String? type;
  String? gatewayCode;
  double? charge;
  String? chargeType;
  double? minimumDeposit;
  double? maximumDeposit;
  double? rate;
  String? currency;
  String? currencySymbol;
  List<FieldOption>? fieldOptions;
  String? paymentDetails;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? gatewayLogo;

  AddMoneyMethod({
    this.id,
    this.gatewayId,
    this.logo,
    this.name,
    this.type,
    this.gatewayCode,
    this.charge,
    this.chargeType,
    this.minimumDeposit,
    this.maximumDeposit,
    this.rate,
    this.currency,
    this.currencySymbol,
    this.fieldOptions,
    this.paymentDetails,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.gatewayLogo,
  });

  factory AddMoneyMethod.fromJson(Map<String, dynamic> json) => AddMoneyMethod(
    id: json["id"],
    gatewayId: json["gateway_id"],
    logo: json["logo"],
    name: json["name"],
    type: json["type"],
    gatewayCode: json["gateway_code"],
    charge: json["charge"],
    chargeType: json["charge_type"],
    minimumDeposit: json["minimum_deposit"],
    maximumDeposit: json["maximum_deposit"],
    rate: json["rate"],
    currency: json["currency"],
    currencySymbol: json["currency_symbol"],
    fieldOptions: json["field_options"] == null
        ? []
        : List<FieldOption>.from(
            json["field_options"]!.map((x) => FieldOption.fromJson(x)),
          ),
    paymentDetails: json["payment_details"],
    status: json["status"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
    gatewayLogo: json["gateway_logo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "gateway_id": gatewayId,
    "logo": logo,
    "name": name,
    "type": type,
    "gateway_code": gatewayCode,
    "charge": charge,
    "charge_type": chargeType,
    "minimum_deposit": minimumDeposit,
    "maximum_deposit": maximumDeposit,
    "rate": rate,
    "currency": currency,
    "currency_symbol": currencySymbol,
    "field_options": fieldOptions == null
        ? []
        : List<dynamic>.from(fieldOptions!.map((x) => x.toJson())),
    "payment_details": paymentDetails,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "gateway_logo": gatewayLogo,
  };
}

class FieldOption {
  String? name;
  String? type;
  String? validation;
  int? id;

  FieldOption({this.name, this.type, this.validation, this.id});

  factory FieldOption.fromJson(Map<String, dynamic> json) => FieldOption(
    name: json["name"],
    type: json["type"],
    validation: json["validation"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "type": type,
    "validation": validation,
    "id": id,
  };
}
