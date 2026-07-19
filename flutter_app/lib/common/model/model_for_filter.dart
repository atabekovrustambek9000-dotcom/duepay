class ModelForFilter {
  int? categoryId;
  int? subCategoryId;
  int? brandId;
  int? providerId;
  double? minPrice;
  double? maxPrice;

  ModelForFilter({
    this.categoryId,
    this.brandId,
    this.minPrice,
    this.maxPrice,
    this.subCategoryId,
    this.providerId,
  });

  factory ModelForFilter.fromJson(Map<String, dynamic> json) {
    return ModelForFilter(
      categoryId: json['category_id'],
      brandId: json['brand_id'],
      minPrice: json['min_price']?.toDouble(),
      maxPrice: json['max_price']?.toDouble(),
      subCategoryId: json['subcategory_id'],
      providerId: json['provider_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'brand_id': brandId,
      'min_price': minPrice,
      'max_price': maxPrice,
      'subcategory_id': subCategoryId,
      'provider_id': providerId,
    };
  }
}
