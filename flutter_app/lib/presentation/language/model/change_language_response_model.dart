class ChangeLanguageListResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;

  ChangeLanguageListResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
  });

  factory ChangeLanguageListResponseModel.fromJson(Map<String, dynamic> json) =>
      ChangeLanguageListResponseModel(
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
  String? locale;
  Map<String, dynamic>? translationsKeys;

  Data({this.locale, this.translationsKeys});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    locale: json["locale"],
    translationsKeys: json["translations_keys"] == null
        ? null
        : Map<String, dynamic>.from(json["translations_keys"]),
  );

  Map<String, dynamic> toJson() => {
    "locale": locale,
    "translations_keys": translationsKeys == null
        ? null
        : Map<String, dynamic>.from(translationsKeys!),
  };
}
