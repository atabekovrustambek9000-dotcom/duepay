class CommonFilterResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;

  CommonFilterResponseModel({this.status, this.message, this.data, this.meta});

  factory CommonFilterResponseModel.fromJson(Map<String, dynamic> json) =>
      CommonFilterResponseModel(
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
  List<Brand>? categories;
  List<Brand>? brands;
  List<Provider>? providers;
  PriceRange? priceRange;

  Data({this.categories, this.brands, this.providers, this.priceRange});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    categories: json["categories"] == null
        ? []
        : List<Brand>.from(json["categories"]!.map((x) => Brand.fromJson(x))),
    brands: json["brands"] == null
        ? []
        : List<Brand>.from(json["brands"]!.map((x) => Brand.fromJson(x))),
    providers: json["providers"] == null
        ? []
        : List<Provider>.from(
            json["providers"]!.map((x) => Provider.fromJson(x)),
          ),
    priceRange: json["price_range"] == null
        ? null
        : PriceRange.fromJson(json["price_range"]),
  );

  Map<String, dynamic> toJson() => {
    "categories": categories == null
        ? []
        : List<dynamic>.from(categories!.map((x) => x.toJson())),
    "brands": brands == null
        ? []
        : List<dynamic>.from(brands!.map((x) => x.toJson())),
    "providers": providers == null
        ? []
        : List<dynamic>.from(providers!.map((x) => x.toJson())),
    "price_range": priceRange?.toJson(),
  };
}

class Brand {
  int? id;
  String? name;
  String? slug;
  String? image;
  String? description;
  List<Brand>? children;

  Brand({
    this.id,
    this.name,
    this.slug,
    this.image,
    this.description,
    this.children,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    image: json["image"],
    description: json["description"],
    children: json["children"] == null
        ? []
        : List<Brand>.from(json["children"]!.map((x) => Brand.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "image": image,
    "description": description,
    "children": children == null
        ? []
        : List<dynamic>.from(children!.map((x) => x.toJson())),
  };
}

class PriceRange {
  String? minPrice;
  String? maxPrice;

  PriceRange({this.minPrice, this.maxPrice});

  factory PriceRange.fromJson(Map<String, dynamic> json) =>
      PriceRange(minPrice: json["min_price"], maxPrice: json["max_price"]);

  Map<String, dynamic> toJson() => {
    "min_price": minPrice,
    "max_price": maxPrice,
  };
}

class Provider {
  int? id;
  String? name;
  String? slug;
  String? image;
  dynamic coverImage;
  String? websiteUrl;
  String? description;

  Provider({
    this.id,
    this.name,
    this.slug,
    this.image,
    this.coverImage,
    this.websiteUrl,
    this.description,
  });

  factory Provider.fromJson(Map<String, dynamic> json) => Provider(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    image: json["image"],
    coverImage: json["cover_image"],
    websiteUrl: json["website_url"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "image": image,
    "cover_image": coverImage,
    "website_url": websiteUrl,
    "description": description,
  };
}
