import '../../home/model/home_response_model.dart';

class ProviderDetailsResponseModel {
  bool? status;
  String? message;
  Data? data;
  Meta? meta;
  int? statusCode;

  ProviderDetailsResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory ProviderDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      ProviderDetailsResponseModel(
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
  Provider? provider;
  List<FlashSaleProduct>? listings;

  Data({this.provider, this.listings});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    provider: json["provider"] == null
        ? null
        : Provider.fromJson(json["provider"]),
    listings: json["listings"] == null
        ? []
        : List<FlashSaleProduct>.from(
            json["listings"]!.map((x) => FlashSaleProduct.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "provider": provider?.toJson(),
    "listings": listings == null
        ? []
        : List<dynamic>.from(listings!.map((x) => x.toJson())),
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
