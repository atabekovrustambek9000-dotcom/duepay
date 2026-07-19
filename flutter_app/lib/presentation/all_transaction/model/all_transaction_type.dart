class TransactionTypeResponseModel {
  bool? status;
  String? message;
  List<TransactionType>? data;
  dynamic meta;
  int? statusCode;

  TransactionTypeResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory TransactionTypeResponseModel.fromJson(Map<String, dynamic> json) =>
      TransactionTypeResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<TransactionType>.from(
                json["data"]!.map((x) => TransactionType.fromJson(x)),
              ),
        meta: json["meta"],
        statusCode: json["status_code"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "meta": meta,
    "status_code": statusCode,
  };
}

class TransactionType {
  String? name;
  String? value;

  TransactionType({this.name, this.value});

  factory TransactionType.fromJson(Map<String, dynamic> json) =>
      TransactionType(name: json["name"], value: json["value"]);

  Map<String, dynamic> toJson() => {"name": name, "value": value};
}
