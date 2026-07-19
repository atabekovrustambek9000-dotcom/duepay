import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:xanzu/backend/public_api.dart';
import 'package:xanzu/presentation/product/model/product_filter_model.dart';

import '../../../app/routes/routes.dart';
import '../model/product_response_model.dart';

class ProductController extends GetxController {
  final PublicApi publicApi;

  ProductController({required this.publicApi});

  // --------------------------- Home Sections ---------------------------
  final RxBool isLoading = false.obs;
  final RxList<Listing> latestProducts = <Listing>[].obs;
  final RxList<Listing> popularProducts = <Listing>[].obs;
  final RxList<Listing> discountedProducts = <Listing>[].obs;

  // ----------------------- Product Type Screen ------------------------
  final RxBool isTypeLoading = false.obs;
  final RxBool isTypeLoadingMore = false.obs;
  final RxBool showTopList = true.obs;
  final RxList<Listing> typeProducts = <Listing>[].obs;
  final RxList<ProductCategory> typeCategories = <ProductCategory>[].obs;
  final RxInt selectedCategoryId = 0.obs;
  final RxInt selectedBrandId = 0.obs;
  final RxInt typePage = 1.obs;
  final RxInt typeLastPage = 1.obs;
  ProductListType? currentType;
  final RxString typeTitle = ''.obs;
  String? _lastTypeValue;
  String? _lastTypeTitle;
  int? _lastCategoryId;
  int? _lastBrandId;

  @override
  void onInit() {
    super.onInit();
    loadProductSections();
  }

  bool get isEmpty =>
      latestProducts.isEmpty &&
      popularProducts.isEmpty &&
      discountedProducts.isEmpty;

  Future<void> loadProductSections() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _fetchByType(ProductListType.latest),
        _fetchByType(ProductListType.popular),
        _fetchByType(ProductListType.discounted),
      ]);

      latestProducts.assignAll(results[0]);
      popularProducts.assignAll(results[1]);
      discountedProducts.assignAll(results[2]);
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<Listing>> _fetchByType(ProductListType type) async {
    final filter = ProductFilterModel(type: type.apiValue, perPage: 6, page: 1);
    final response = await publicApi.getProduct(filter);
    if (response.status == true) {
      return (response.data?.listings ?? []).take(6).toList();
    }
    return [];
  }

  void onSeeAll(ProductListType type) {
    Get.toNamed(
      BaseRoute.productTypeScreen,
      arguments: {'type': type.apiValue, 'title': type.title},
    );
  }

  void ensureTypeContext(dynamic args) {
    final typeValue = args is Map ? args['type'] as String? : null;
    final titleValue = args is Map ? args['title'] as String? : null;
    final categoryId = args is Map ? args['categoryId'] as int? : null;
    final brandId = args is Map ? args['brandId'] as int? : null;
    if (_lastTypeValue == typeValue &&
        _lastTypeTitle == titleValue &&
        _lastCategoryId == categoryId &&
        _lastBrandId == brandId) {
      return;
    }
    _lastTypeValue = typeValue;
    _lastTypeTitle = titleValue;
    _lastCategoryId = categoryId;
    _lastBrandId = brandId;

    if (categoryId != null && categoryId > 0 && typeValue == null) {
      typeTitle.value = titleValue ?? '';
      initCategoryProducts(categoryId);
      return;
    }

    if (brandId != null && brandId > 0 && typeValue == null) {
      typeTitle.value = titleValue ?? '';
      initBrandProducts(brandId);
      return;
    }

    final type = parseProductListType(typeValue);
    typeTitle.value = titleValue ?? type.title;
    initTypeProducts(type);
  }

  void initTypeProducts(ProductListType type) {
    currentType = type;
    showTopList.value = true;
    typePage.value = 1;
    typeLastPage.value = 1;
    typeProducts.clear();
    typeCategories.clear();
    selectedCategoryId.value = 0;
    selectedBrandId.value = 0;
    loadTypeProducts();
  }

  void initCategoryProducts(int categoryId) {
    currentType = null;
    showTopList.value = true;
    typePage.value = 1;
    typeLastPage.value = 1;
    typeProducts.clear();
    typeCategories.clear();
    selectedCategoryId.value = categoryId;
    selectedBrandId.value = 0;
    loadTypeProducts();
  }

  void initBrandProducts(int brandId) {
    currentType = null;
    showTopList.value = true;
    typePage.value = 1;
    typeLastPage.value = 1;
    typeProducts.clear();
    typeCategories.clear();
    selectedCategoryId.value = 0;
    selectedBrandId.value = brandId;
    loadTypeProducts();
  }

  Future<void> loadTypeProducts() async {
    final isFirstPage = typePage.value == 1;
    if (isFirstPage) {
      isTypeLoading.value = true;
    } else {
      isTypeLoadingMore.value = true;
    }

    try {
      final filter = ProductFilterModel(
        type: currentType?.apiValue,
        perPage: 20,
        page: typePage.value,
        withCategories: isFirstPage ? 1 : 0,
        categoryId: selectedCategoryId.value > 0
            ? selectedCategoryId.value
            : null,
        brandId: selectedBrandId.value > 0 ? selectedBrandId.value : null,
      );
      final response = await publicApi.getProduct(filter);
      if (response.status == true) {
        final items = response.data?.listings ?? [];
        if (isFirstPage) {
          typeProducts.assignAll(items);
          typeCategories.assignAll(response.data?.categories ?? []);
        } else {
          typeProducts.addAll(items);
        }
        typePage.value = response.meta?.currentPage ?? typePage.value;
        typeLastPage.value = response.meta?.lastPage ?? typeLastPage.value;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isTypeLoading.value = false;
      isTypeLoadingMore.value = false;
    }
  }

  void onTypeScroll(ScrollMetrics metrics) {
    if (metrics.pixels >= metrics.maxScrollExtent - 200) {
      loadMoreTypeProducts();
    }
  }

  void loadMoreTypeProducts() {
    if (typePage.value >= typeLastPage.value) return;
    if (isTypeLoadingMore.value) return;
    typePage.value += 1;
    loadTypeProducts();
  }

  // --------------------------- UI Helpers ----------------------------

  void selectCategory(int categoryId) {
    if (selectedCategoryId.value == categoryId) return;
    showTopList.value = false;
    selectedCategoryId.value = categoryId;
    typePage.value = 1;
    typeLastPage.value = 1;
    typeProducts.clear();
    loadTypeProducts();
  }
}

enum ProductListType {
  latest,
  popular,
  discounted,
  flash,
  bestSelling,
  trending,
}

extension ProductListTypeX on ProductListType {
  String get apiValue {
    switch (this) {
      case ProductListType.latest:
        return 'latest';
      case ProductListType.popular:
        return 'popular';
      case ProductListType.discounted:
        return 'discounted';
      case ProductListType.flash:
        return 'flash';
      case ProductListType.bestSelling:
        return 'best_selling';
      case ProductListType.trending:
        return 'trending';
    }
  }

  String get title {
    switch (this) {
      case ProductListType.latest:
        return 'Latest Product';
      case ProductListType.popular:
        return 'Popular Product';
      case ProductListType.discounted:
        return 'Discount Product';
      case ProductListType.flash:
        return 'Flash Sale';
      case ProductListType.bestSelling:
        return 'Best Selling';
      case ProductListType.trending:
        return 'Trending';
    }
  }
}

ProductListType parseProductListType(String? value) {
  switch (value) {
    case 'popular':
      return ProductListType.popular;
    case 'discounted':
      return ProductListType.discounted;
    case 'latest':
      return ProductListType.latest;
    case 'flash':
      return ProductListType.flash;
    case 'best_selling':
      return ProductListType.bestSelling;
    case 'trending':
      return ProductListType.trending;
    default:
      return ProductListType.latest;
  }
}
