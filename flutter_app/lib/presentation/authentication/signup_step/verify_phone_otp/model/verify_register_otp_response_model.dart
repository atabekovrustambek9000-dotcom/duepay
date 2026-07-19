class VerifyResgisterFieldResponseModel {
    bool? status;
    String? message;
    Data? data;
    dynamic meta;

    VerifyResgisterFieldResponseModel({
        this.status,
        this.message,
        this.data,
        this.meta,
    });

    factory VerifyResgisterFieldResponseModel.fromJson(Map<String, dynamic> json) => VerifyResgisterFieldResponseModel(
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
    int? otpId;

    Data({
        this.otpId,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        otpId: json["otp_id"],
    );

    Map<String, dynamic> toJson() => {
        "otp_id": otpId,
    };
}
