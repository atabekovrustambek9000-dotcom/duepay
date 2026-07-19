import '../../home/model/home_response_model.dart';

class ProductDetailsResponseModel {
  bool? status;
  String? message;
  ProductDetailsData? data;
  dynamic meta;

  ProductDetailsResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
  });

  factory ProductDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      ProductDetailsResponseModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : ProductDetailsData.fromJson(json["data"]),
        meta: json["meta"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
    "meta": meta,
  };
}

class ProductDetailsData {
  int? id;
  String? productName;
  String? redirectUrl;
  String? description;
  List<String>? galleryImages;
  String? price;
  String? discountType;
  String? discountValue;
  String? finalPrice;
  bool? hasAttributes;
  bool? hasDiscount;
  String? discountText;
  double? avgRating;
  int? totalReviews;
  int? soldCount;
  int? quantity;
  String? type;
  Map<String, List<ProductAttributeOption>>? attributes;
  CategoryLite? category;
  dynamic brand;
  Reviews? reviews;
  ShippingInfo? shippingInfo;

  ProductDetailsData({
    this.id,
    this.productName,
    this.redirectUrl,
    this.description,
    this.galleryImages,
    this.price,
    this.discountType,
    this.discountValue,
    this.finalPrice,
    this.hasAttributes,
    this.hasDiscount,
    this.discountText,
    this.avgRating,
    this.totalReviews,
    this.soldCount,
    this.quantity,
    this.type,
    this.attributes,
    this.category,
    this.brand,
    this.reviews,
    this.shippingInfo,
  });

  factory ProductDetailsData.fromJson(Map<String, dynamic> json) {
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

    return ProductDetailsData(
      id: json["id"],
      productName: json["product_name"],
      redirectUrl: json["redirect_url"],
      description: json["description"],
      galleryImages: json["gallery_images"] == null
          ? []
          : List<String>.from(json["gallery_images"]!.map((x) => x.toString())),
      price: json["price"],
      discountType: json["discount_type"],
      discountValue: json["discount_value"],
      finalPrice: json["final_price"],
      hasAttributes: json["has_attributes"],
      hasDiscount: json["has_discount"],
      discountText: json["discount_text"],
      avgRating: json["avg_rating"] == null
          ? null
          : (json["avg_rating"] as num).toDouble(),
      totalReviews: json["total_reviews"],
      soldCount: json["sold_count"],
      quantity: json["quantity"],
      type: json["type"],
      attributes: parsedAttributes,
      category: json["category"] == null
          ? null
          : CategoryLite.fromJson(json["category"]),
      brand: json["brand"],
      reviews: json["reviews"] == null
          ? null
          : Reviews.fromJson(json["reviews"]),
      shippingInfo: json["shipping_info"] == null
          ? null
          : ShippingInfo.fromJson(json["shipping_info"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_name": productName,
    "redirect_url": redirectUrl,
    "description": description,
    "gallery_images": galleryImages == null
        ? []
        : List<dynamic>.from(galleryImages!.map((x) => x)),
    "price": price,
    "discount_type": discountType,
    "discount_value": discountValue,
    "final_price": finalPrice,
    "has_attributes": hasAttributes,
    "has_discount": hasDiscount,
    "discount_text": discountText,
    "avg_rating": avgRating,
    "total_reviews": totalReviews,
    "sold_count": soldCount,
    "quantity": quantity,
    "type": type,
    "attributes": attributes == null
        ? {}
        : attributes!.map(
            (k, v) => MapEntry(k, List<dynamic>.from(v.map((x) => x.toJson()))),
          ),
    "category": category?.toJson(),
    "brand": brand,
    "reviews": reviews?.toJson(),
    "shipping_info": shippingInfo?.toJson(),
  };
}

class ProductAttributeOption {
  int? id;
  String? name;
  String? price;
  String? discountType;
  String? discountAmount;
  bool? hasDiscount;
  String? finalPrice;
  int? qty;

  ProductAttributeOption({
    this.id,
    this.name,
    this.price,
    this.discountType,
    this.discountAmount,
    this.hasDiscount,
    this.finalPrice,
    this.qty,
  });

  factory ProductAttributeOption.fromJson(Map<String, dynamic> json) =>
      ProductAttributeOption(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        discountType: json["discount_type"],
        discountAmount: json["discount_amount"],
        hasDiscount: json["has_discount"],
        finalPrice: json["final_price"],
        qty: json["qty"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "price": price,
    "discount_type": discountType,
    "discount_amount": discountAmount,
    "has_discount": hasDiscount,
    "final_price": finalPrice,
    "qty": qty,
  };
}

class CategoryLite {
  int? id;
  String? name;
  String? slug;

  CategoryLite({this.id, this.name, this.slug});

  factory CategoryLite.fromJson(Map<String, dynamic> json) =>
      CategoryLite(id: json["id"], name: json["name"], slug: json["slug"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name, "slug": slug};
}

class Reviews {
  double? average;
  int? total;
  List<int>? countByRating;
  String? reviewSummary;
  List<ListElement>? list;

  Reviews({
    this.average,
    this.total,
    this.countByRating,
    this.reviewSummary,
    this.list,
  });

  factory Reviews.fromJson(Map<String, dynamic> json) => Reviews(
    average: json["average"]?.toDouble(),
    total: json["total"],
    countByRating: json["count_by_rating"] == null
        ? []
        : List<int>.from(json["count_by_rating"]!.map((x) => x)),
    reviewSummary: json["review_summary"],
    list: json["list"] == null
        ? []
        : List<ListElement>.from(
            json["list"]!.map((x) => ListElement.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "average": average,
    "total": total,
    "count_by_rating": countByRating == null
        ? []
        : List<dynamic>.from(countByRating!.map((x) => x)),
    "review_summary": reviewSummary,
    "list": list == null
        ? []
        : List<dynamic>.from(list!.map((x) => x.toJson())),
  };
}

class ListElement {
  int? id;
  String? buyerName;
  String? buyerAvatar;
  int? rating;
  String? review;
  List<String>? attachments;
  String? created;

  ListElement? reply;

  ListElement({
    this.id,
    this.buyerName,
    this.buyerAvatar,
    this.rating,
    this.review,
    this.created,
    this.attachments,
    this.reply,
  });

  factory ListElement.fromJson(Map<String, dynamic> json) => ListElement(
    id: json["id"],
    buyerName: json["name"],
    buyerAvatar: json["avatar"],
    rating: json["rating"],
    review: json["review"],
    created: json["created"],
    attachments: json["attachments"] == null
        ? []
        : List<String>.from(json["attachments"]!.map((x) => x)),
    reply: json["reply"] == null ? null : ListElement.fromJson(json["reply"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "buyer_name": buyerName,
    "buyer_avatar": buyerAvatar,
    "rating": rating,
    "review": review,
    "created": created,
    "attachments": attachments == null
        ? []
        : List<dynamic>.from(attachments!.map((x) => x)),
    "reply": reply?.toJson(),
  };
}
