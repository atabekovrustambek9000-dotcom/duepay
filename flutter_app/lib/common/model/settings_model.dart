class SettingResponseModel {
    bool? status;
    String? message;
    List<Setting>? data;
    dynamic meta;

    SettingResponseModel({
        this.status,
        this.message,
        this.data,
        this.meta,
    });

    factory SettingResponseModel.fromJson(Map<String, dynamic> json) => SettingResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Setting>.from(json["data"]!.map((x) => Setting.fromJson(x))),
        meta: json["meta"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "meta": meta,
    };
}

class Setting {
    String? name;
    String? value;

    Setting({
        this.name,
        this.value,
    });

    factory Setting.fromJson(Map<String, dynamic> json) => Setting(
        name: json["name"],
        value: json["value"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "value": value,
    };
}
