class ProductFilterModel {
  int? perPage;
  int? categoryId;
  int? subCategoryId;
  int? brandId;
  int? providerId;
  String? search;
  double? minPrice;
  double? maxPrice;
  String? type;
  int? page;
  int? withCategories;
  String? aiSearch;

  ProductFilterModel({
    this.perPage,
    this.categoryId,
    this.subCategoryId,
    this.brandId,
    this.providerId,
    this.search,
    this.minPrice,
    this.maxPrice,
    this.type,
    this.page,
    this.withCategories,
    this.aiSearch,
  });

  factory ProductFilterModel.fromJson(Map<String, dynamic> json) {
    return ProductFilterModel(
      perPage: json['per_page'],
      categoryId: json['category_id'],
      subCategoryId: json['subcategory_id'],
      brandId: json['brand_id'],
      providerId: json['provider_id'],
      search: json['search'],
      minPrice: json['min_price']?.toDouble(),
      maxPrice: json['max_price']?.toDouble(),
      type: json['type'],
      page: json['page'],
      withCategories: json['with_categories'],
      aiSearch: json['ai_search'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'per_page': perPage,
      'category_id': categoryId,
      'subcategory_id': subCategoryId,
      'brand_id': brandId,
      'provider_id': providerId,
      'search': search,
      'min_price': minPrice,
      'max_price': maxPrice,
      'type': type,
      'page': page,
      'with_categories': withCategories,
      'ai_search': aiSearch,
    };
  }
}
