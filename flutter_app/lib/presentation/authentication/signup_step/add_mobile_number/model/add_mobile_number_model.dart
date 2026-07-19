class AddMobileNumberResponseModel {
    bool? status;
    String? message;
    Data? data;
    dynamic meta;

    AddMobileNumberResponseModel({
        this.status,
        this.message,
        this.data,
        this.meta,
    });

    factory AddMobileNumberResponseModel.fromJson(Map<String, dynamic> json) => AddMobileNumberResponseModel(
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
    dynamic otp;

    Data({
        this.otp,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        otp: json["otp"],
    );

    Map<String, dynamic> toJson() => {
        "otp": otp,
    };
}
