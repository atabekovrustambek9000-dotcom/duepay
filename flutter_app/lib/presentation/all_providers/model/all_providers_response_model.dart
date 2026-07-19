import '../../home/model/home_response_model.dart';

class AllProvidersResponseModel {
  bool? status;
  String? message;
  List<Provider>? data;
  dynamic meta;
  int? statusCode;

  AllProvidersResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
    this.statusCode,
  });

  factory AllProvidersResponseModel.fromJson(Map<String, dynamic> json) =>
      AllProvidersResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Provider>.from(
                json["data"]!.map((x) => Provider.fromJson(x)),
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


