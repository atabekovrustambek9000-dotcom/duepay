class CountryModelResponse {
  bool? status;
  String? message;
  List<Country>? data;
  dynamic meta;

  CountryModelResponse({this.status, this.message, this.data, this.meta});

  factory CountryModelResponse.fromJson(Map<String, dynamic> json) =>
      CountryModelResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Country>.from(json["data"]!.map((x) => Country.fromJson(x))),
        meta: json["meta"],
      );
}

class Country {
  int? id;
  String? name;
  String? code;
  String? dialCode;
  bool? selected;

  Country({this.id, this.name, this.code, this.dialCode, this.selected});

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    dialCode: json["dial_code"],
    selected: json["selected"],
  );
}
