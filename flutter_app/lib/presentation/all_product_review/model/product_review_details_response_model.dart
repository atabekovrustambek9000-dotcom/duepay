class ProductReviewDetailsResponseModel {
  bool? status;
  String? message;
  Data? data;
  Meta? meta;

  ProductReviewDetailsResponseModel({
    this.status,
    this.message,
    this.data,
    this.meta,
  });

  factory ProductReviewDetailsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => ProductReviewDetailsResponseModel(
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
  int? listingId;
  int? totalReviews;
  Map<String, int>? reviewCountByRating;
  String? reviewSummary;
  List<Review>? reviews;

  Data({
    this.listingId,
    this.totalReviews,
    this.reviewCountByRating,
    this.reviewSummary,
    this.reviews,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    listingId: json["listing_id"],
    totalReviews: json["total_reviews"],
    reviewCountByRating: Map.from(
      json["review_count_by_rating"]!,
    ).map((k, v) => MapEntry<String, int>(k, v)),
    reviewSummary: json["review_summary"],
    reviews: json["reviews"] == null
        ? []
        : List<Review>.from(json["reviews"]!.map((x) => Review.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "listing_id": listingId,
    "total_reviews": totalReviews,
    "review_count_by_rating": Map.from(
      reviewCountByRating!,
    ).map((k, v) => MapEntry<String, dynamic>(k, v)),
    "review_summary": reviewSummary,
    "reviews": reviews == null
        ? []
        : List<dynamic>.from(reviews!.map((x) => x.toJson())),
  };
}

class Review {
  int? id;
  String? buyerName;
  String? buyerAvatar;
  int? rating;
  String? review;
  String? created;
  List<String>? attachments;
  Review? reply;

  Review({
    this.id,
    this.buyerName,
    this.buyerAvatar,
    this.rating,
    this.review,
    this.created,
    this.attachments,
    this.reply,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json["id"],
    buyerName: json["name"],
    buyerAvatar: json["avatar"],
    rating: json["rating"],
    review: json["review"],
    created: json["created"],
    attachments: json["attachments"] == null
        ? []
        : List<String>.from(json["attachments"]!.map((x) => x)),
    reply: json["reply"] == null ? null : Review.fromJson(json["reply"]),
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
