import '../../home/model/home_response_model.dart';
import '../../product_details/model/product_details_response_model.dart';

class ProductResponseModel {
  bool? status;
  String? message;
  Data? data;
  Meta? meta;

  ProductResponseModel({this.status, this.message, this.data, this.meta});

  factory ProductResponseModel.fromJson(Map<String, dynamic> json) =>
      ProductResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta?.toJson(),
  };
}

class Data {
  List<Listing>? listings;
  List<ProductCategory>? categories;

  Data({this.listings, this.categories});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    listings: json["listings"] == null
        ? []
        : List<Listing>.from(json["listings"]!.map((x) => Listing.fromJson(x))),
    categories: json["categories"] == null
        ? []
        : List<ProductCategory>.from(
            json["categories"]!.map((x) => ProductCategory.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "listings": listings == null
        ? []
        : List<dynamic>.from(listings!.map((x) => x.toJson())),
    "categories": categories == null
        ? []
        : List<dynamic>.from(categories!.map((x) => x.toJson())),
  };
}

class ProductCategory {
  int? id;
  String? name;
  String? slug;
  String? image;
  String? description;

  ProductCategory({
    this.id,
    this.name,
    this.slug,
    this.image,
    this.description,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        id: json["id"],
        name: json["name"],
        slug: json["slug"],
        image: json["image"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "image": image,
    "description": description,
  };
}

class Listing {
  int? id;
  String? productName;
  String? redirectUrl;
  String? thumbnail;
  String? price;
  String? finalPrice;
  bool? hasDiscount;
  String? discountText;
  int? quantity;
  String? type;
  Map<String, List<ProductAttributeOption>>? attributes;
  ShippingInfo? shippingInfo;

  Listing({
    this.id,
    this.productName,
    this.redirectUrl,
    this.thumbnail,
    this.price,
    this.finalPrice,
    this.hasDiscount,
    this.discountText,
    this.quantity,
    this.type,
    this.attributes,
    this.shippingInfo,
  });

  factory Listing.fromJson(Map<String, dynamic> json) {
    final rawAttributes = json["attributes"];
    Map<String, List<ProductAttributeOption>> parsedAttributes = {};
    if (rawAttributes is Map) {
      rawAttributes.forEach((key, value) {
        if (value is List) {
          parsedAttributes[key.toString()] = value
              .map((e) => ProductAttributeOption.fromJson(e))
              .toList();
        }
      });
    }
    return Listing(
      id: json["id"],
      productName: json["product_name"],
      redirectUrl: json["redirect_url"],
      thumbnail: json["thumbnail"],
      price: json["price"],
      finalPrice: json["final_price"],
      hasDiscount: json["has_discount"],
      discountText: json["discount_text"],
      quantity: json["quantity"],
      type: json["type"],
      attributes: parsedAttributes,
      shippingInfo: json["shipping_info"] == null
          ? null
          : ShippingInfo.fromJson(json["shipping_info"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_name": productName,
    "redirect_url": redirectUrl,
    "thumbnail": thumbnail,
    "price": price,
    "final_price": finalPrice,
    "has_discount": hasDiscount,
    "discount_text": discountText,
    "quantity": quantity,
    "type": type,
    "attributes": attributes == null
        ? {}
        : attributes!.map(
            (key, value) =>
                MapEntry(key, List<dynamic>.from(value.map((x) => x.toJson()))),
          ),
    "shipping_info": shippingInfo?.toJson(),
  };
}


class Meta {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  Meta({this.currentPage, this.lastPage, this.perPage, this.total});

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    currentPage: json["current_page"],
    lastPage: json["last_page"],
    perPage: json["per_page"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "last_page": lastPage,
    "per_page": perPage,
    "total": total,
  };
}
