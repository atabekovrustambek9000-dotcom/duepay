class LanguageListResponseModel {
    bool? status;
    String? message;
    List<Language>? data;
    dynamic meta;

    LanguageListResponseModel({
        this.status,
        this.message,
        this.data,
        this.meta,
    });

    factory LanguageListResponseModel.fromJson(Map<String, dynamic> json) => LanguageListResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Language>.from(json["data"]!.map((x) => Language.fromJson(x))),
        meta: json["meta"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "meta": meta,
    };
}

class Language {
    int? id;
    dynamic flag;
    String? name;
    String? locale;
    bool? isRtl;
    bool? isDefault;
    bool? status;

    Language({
        this.id,
        this.flag,
        this.name,
        this.locale,
        this.isRtl,
        this.isDefault,
        this.status,
    });

    factory Language.fromJson(Map<String, dynamic> json) => Language(
        id: json["id"],
        flag: json["flag"],
        name: json["name"],
        locale: json["locale"],
        isRtl: json["is_rtl"],
        isDefault: json["is_default"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "flag": flag,
        "name": name,
        "locale": locale,
        "is_rtl": isRtl,
        "is_default": isDefault,
        "status": status,
    };
}
