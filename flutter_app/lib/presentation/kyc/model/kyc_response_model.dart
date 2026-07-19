class KycResponseModel {
  bool? status;
  String? message;
  List<Kyc>? data;

  KycResponseModel({this.status, this.message, this.data});

  factory KycResponseModel.fromJson(Map<String, dynamic> json) =>
      KycResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Kyc>.from(json["data"]!.map((x) => Kyc.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Kyc {
  int? id;
  String? name;
  String? icon;
  List<Field>? fields;
  int? status;

  Kyc({this.id, this.name, this.icon, this.fields, this.status});

  factory Kyc.fromJson(Map<String, dynamic> json) => Kyc(
    id: json["id"],
    name: json["name"],
    icon: json["icon"],
    fields: json["fields"] == null
        ? []
        : List<Field>.from(json["fields"]!.map((x) => Field.fromJson(x))),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "icon": icon,
    "fields": fields == null
        ? []
        : List<dynamic>.from(fields!.map((x) => x.toJson())),
    "status": status,
  };
}

class Field {
  String? name;
  String? type;
  String? validation;
  String? title;
  String? description;
  String? instructionImage;
  int? id;

  Field({
    this.name,
    this.type,
    this.validation,
    this.title,
    this.description,
    this.instructionImage,
    this.id,
  });

  factory Field.fromJson(Map<String, dynamic> json) => Field(
    name: json["name"],
    type: json["type"],
    validation: json["validation"],
    title: json["title"],
    description: json["description"],
    instructionImage: json["instruction_image"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "type": type,
    "validation": validation,
    "title": title,
    "description": description,
    "instruction_image": instructionImage,
    "id": id,
  };
}
