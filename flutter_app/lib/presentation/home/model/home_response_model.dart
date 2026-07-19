import '../../product_details/model/product_details_response_model.dart';

class HomeResponseModel {
  bool? status;
  String? message;
  Data? data;
  dynamic meta;

  HomeResponseModel({this.status, this.message, this.data, this.meta});

  factory HomeResponseModel.fromJson(Map<String, dynamic> json) =>
      HomeResponseModel(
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
  List<Banner>? banners;
  Coupon? coupon;
  List<PopularBrand>? trendingCategories;
  List<PopularBrand>? popularBrands;
  Products? products;
  List<Provider>? providers;
  FlashSaleMeta? flashSaleMeta;

  Data({
    this.banners,
    this.coupon,
    this.trendingCategories,
    this.popularBrands,
    this.products,
    this.providers,
    this.flashSaleMeta,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    banners: json["banners"] == null
        ? []
        : List<Banner>.from(json["banners"]!.map((x) => Banner.fromJson(x))),
    coupon: json["coupon"] == null ? null : Coupon.fromJson(json["coupon"]),
    trendingCategories: json["trending_categories"] == null
        ? []
        : List<PopularBrand>.from(
            json["trending_categories"]!.map((x) => PopularBrand.fromJson(x)),
          ),
    popularBrands: json["popular_brands"] == null
        ? []
        : List<PopularBrand>.from(
            json["popular_brands"]!.map((x) => PopularBrand.fromJson(x)),
          ),
    providers: json["providers"] == null
        ? []
        : List<Provider>.from(
            json["providers"]!.map((x) => Provider.fromJson(x)),
          ),
    products: json["products"] == null
        ? null
        : Products.fromJson(json["products"]),

    flashSaleMeta: json["flash_sale_meta"] == null
        ? null
        : FlashSaleMeta.fromJson(json["flash_sale_meta"]),
  );

  Map<String, dynamic> toJson() => {
    "banners": banners == null
        ? []
        : List<dynamic>.from(banners!.map((x) => x.toJson())),
    "coupon": coupon?.toJson(),
    "trending_categories": trendingCategories == null
        ? []
        : List<dynamic>.from(trendingCategories!.map((x) => x.toJson())),
    "popular_brands": popularBrands == null
        ? []
        : List<dynamic>.from(popularBrands!.map((x) => x.toJson())),
    "providers": providers == null
        ? []
        : List<dynamic>.from(providers!.map((x) => x.toJson())),
    "products": products?.toJson(),
    "flash_sale_meta": flashSaleMeta?.toJson(),
  };
}

class Products {
  List<FlashSaleProduct>? flashSaleProducts;
  List<FlashSaleProduct>? trendingProducts;
  List<FlashSaleProduct>? bestSellingProducts;
  List<FlashSaleProduct>? latestProducts;

  Products({
    this.flashSaleProducts,
    this.trendingProducts,
    this.bestSellingProducts,
    this.latestProducts,
  });

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    flashSaleProducts: json["flash_sale_products"] == null
        ? []
        : List<FlashSaleProduct>.from(
            json["flash_sale_products"]!.map(
              (x) => FlashSaleProduct.fromJson(x),
            ),
          ),
    trendingProducts: json["trending_products"] == null
        ? []
        : List<FlashSaleProduct>.from(
            json["trending_products"]!.map((x) => FlashSaleProduct.fromJson(x)),
          ),
    bestSellingProducts: json["best_selling_products"] == null
        ? []
        : List<FlashSaleProduct>.from(
            json["best_selling_products"]!.map(
              (x) => FlashSaleProduct.fromJson(x),
            ),
          ),
    latestProducts: json["latest_products"] == null
        ? []
        : List<FlashSaleProduct>.from(
            json["latest_products"]!.map((x) => FlashSaleProduct.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "flash_sale_products": flashSaleProducts == null
        ? []
        : List<dynamic>.from(flashSaleProducts!.map((x) => x.toJson())),
    "trending_products": trendingProducts == null
        ? []
        : List<dynamic>.from(trendingProducts!.map((x) => x.toJson())),
    "best_selling_products": bestSellingProducts == null
        ? []
        : List<dynamic>.from(bestSellingProducts!.map((x) => x.toJson())),
    "latest_products": latestProducts == null
        ? []
        : List<dynamic>.from(latestProducts!.map((x) => x.toJson())),
  };
}

class Banner {
  int? id;
  String? name;
  dynamic description;
  String? image;
  int? categoryId;
  String? slug;

  Banner({
    this.id,
    this.name,
    this.description,
    this.image,
    this.categoryId,
    this.slug,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    image: json["image"],
    categoryId: json["category_id"],
    slug: json["slug"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "image": image,
    "category_id": categoryId,
    "slug": slug,
  };
}

class Coupon {
  int? id;
  String? code;
  String? discountType;
  String? discountValue;
  int? maxUseLimit;
  int? totalUsed;
  String? expiresAt;

  Coupon({
    this.id,
    this.code,
    this.discountType,
    this.discountValue,
    this.maxUseLimit,
    this.totalUsed,
    this.expiresAt,
  });

  factory Coupon.fromJson(Map<String, dynamic> json) => Coupon(
    id: json["id"],
    code: json["code"],
    discountType: json["discount_type"],
    discountValue: json["discount_value"],
    maxUseLimit: json["max_use_limit"],
    totalUsed: json["total_used"],
    expiresAt: json["expires_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "code": code,
    "discount_type": discountType,
    "discount_value": discountValue,
    "max_use_limit": maxUseLimit,
    "total_used": totalUsed,
    "expires_at": expiresAt,
  };
}

class FlashSaleMeta {
  String? flashSaleStatus;
  String? flashSaleStartDate;
  String? flashSaleEndDate;

  FlashSaleMeta({
    this.flashSaleStatus,
    this.flashSaleStartDate,
    this.flashSaleEndDate,
  });

  factory FlashSaleMeta.fromJson(Map<String, dynamic> json) => FlashSaleMeta(
    flashSaleStatus: json["flash_sale_status"],
    flashSaleStartDate: json["flash_sale_start_date"],
    flashSaleEndDate: json["flash_sale_end_date"],
  );

  Map<String, dynamic> toJson() => {
    "flash_sale_status": flashSaleStatus,
    "flash_sale_start_date": flashSaleStartDate,
    "flash_sale_end_date": flashSaleEndDate,
  };
}

class FlashSaleProduct {
  int? id;
  String? productName;
  String? redirectUrl;
  String? thumbnail;
  String? price;
  dynamic finalPrice;
  bool? hasDiscount;
  String? discountText;
  int? quantity;
  String? type;
  Map<String, List<ProductAttributeOption>>? attributes;
  ShippingInfo? shippingInfo;

  FlashSaleProduct({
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

  factory FlashSaleProduct.fromJson(Map<String, dynamic> json) {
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
    return FlashSaleProduct(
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

class PopularBrand {
  int? id;
  String? name;
  String? slug;
  String? image;
  String? description;

  PopularBrand({this.id, this.name, this.slug, this.image, this.description});

  factory PopularBrand.fromJson(Map<String, dynamic> json) => PopularBrand(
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

class ShippingInfo {
  String? charge;
  String? chargeType;

  ShippingInfo({this.charge, this.chargeType});

  factory ShippingInfo.fromJson(Map<String, dynamic> json) =>
      ShippingInfo(charge: json["charge"], chargeType: json["charge_type"]);

  Map<String, dynamic> toJson() => {
    "charge": charge,
    "charge_type": chargeType,
  };
}
