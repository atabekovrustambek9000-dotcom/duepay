class CommonSuccessModel {
  bool? status;
  String? message;

  CommonSuccessModel({this.status, this.message});

  factory CommonSuccessModel.fromJson(Map<String, dynamic> json) =>
      CommonSuccessModel(status: json["status"], message: json["message"]);

  Map<String, dynamic> toJson() => {"status": status, "message": message};
}
