class RegisterFieldResponseModel {
  bool? status;
  List<RegisterField>? data;

  RegisterFieldResponseModel({this.status, this.data});

  factory RegisterFieldResponseModel.fromJson(Map<String, dynamic> json) =>
      RegisterFieldResponseModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<RegisterField>.from(
                json["data"]!.map((x) => RegisterField.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class RegisterField {
  String? key;
  String? value;

  RegisterField({this.key, this.value});

  factory RegisterField.fromJson(Map<String, dynamic> json) =>
      RegisterField(key: json["key"], value: json["value"]);

  Map<String, dynamic> toJson() => {"key": key, "value": value};
}
