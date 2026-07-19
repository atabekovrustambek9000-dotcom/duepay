class OnboardingResponseModel {
  bool? status;
  List<OnboardingImages>? data;

  OnboardingResponseModel({this.status, this.data});

  factory OnboardingResponseModel.fromJson(Map<String, dynamic> json) =>
      OnboardingResponseModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<OnboardingImages>.from(
                json["data"]!.map((x) => OnboardingImages.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class OnboardingImages {
  String? screen;
  String? description;
  String? image;
  String? title;

  OnboardingImages({this.screen, this.description, this.image, this.title});

  factory OnboardingImages.fromJson(Map<String, dynamic> json) =>
      OnboardingImages(
        screen: json["screen"],
        description: json["description"],
        image: json["image"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
    "screen": screen,
    "description": description,
    "image": image,
    "title": title,
  };
}
