import '../../home/model/home_response_model.dart';

class PopularBrandResponseModel {
  bool? status;
  String? message;
  List<PopularBrand>? data;
  dynamic meta;
  int? statusCode;

  PopularBrandResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory PopularBrandResponseModel.fromJson(Map<String, dynamic> json) =>
      PopularBrandResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<PopularBrand>.from(
                json["data"]!.map((x) => PopularBrand.fromJson(x)),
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
