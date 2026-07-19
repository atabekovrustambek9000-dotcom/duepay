import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../backend/public_api.dart';
import '../../../presentation/product/model/product_filter_model.dart';
import '../../../presentation/product/model/product_response_model.dart';
import '../../model/common_filter_response_model.dart';
import '../../model/model_for_filter.dart';

class SearchFilterController extends GetxController {
  final PublicApi publicApi;

  SearchFilterController({required this.publicApi});

  // --------------------------- Search State ---------------------------
  final TextEditingController searchController = TextEditingController();
  final RxString searchText = ''.obs;
  final RxBool isSearchFocused = false.obs;
  final RxBool isAiSearchMode = false.obs;
  late FocusNode searchFocusNode;

  // --------------------------- Filter State ---------------------------
  final RxBool isFilterLoading = false.obs;
  final RxList<Brand> categories = <Brand>[].obs;
  final RxList<Brand> subCategories = <Brand>[].obs;
  final RxList<Brand> brands = <Brand>[].obs;
  final RxList<Provider> providers = <Provider>[].obs;
  final RxInt selectedCategoryId = 0.obs;
  final RxInt selectedSubCategoryId = 0.obs;
  final RxInt selectedBrandId = 0.obs;
  final RxInt selectedProviderId = 0.obs;
  final RxDouble minPriceLimit = 1.0.obs;
  final RxDouble maxPriceLimit = 500000.0.obs;
  final Rx<RangeValues> priceRange = const RangeValues(1, 500000).obs;

  // --------------------------- Search Results --------------------------
  final RxBool isSearchLoading = false.obs;
  final RxBool isSearchLoadingMore = false.obs;
  final RxList<Listing> searchProducts = <Listing>[].obs;
  final RxBool isDefaultProductsLoading = false.obs;
  final RxList<Listing> defaultProducts = <Listing>[].obs;
  final RxBool isShowingSearchResults = false.obs;
  final RxInt searchPage = 1.obs;
  final RxInt searchLastPage = 1.obs;
  String _lastSearchKey = '';
  Timer? _searchDebounce;
  bool _skipPriceFilterOnce = false;

  @override
  void onInit() {
    super.onInit();
    searchFocusNode = FocusNode()
      ..addListener(() {
        isSearchFocused.value = searchFocusNode.hasFocus;
      });
    loadFilterData();
    loadDefaultProducts();
  }

  void onSearchChanged(String value) {
    searchText.value = value;
    _searchDebounce?.cancel();
    if (value.trim().isEmpty) {
      isSearchLoading.value = false;
      isShowingSearchResults.value = false;
      searchProducts.clear();
      searchPage.value = 1;
      searchLastPage.value = 1;
      ensureDefaultProducts();
      return;
    }
    isSearchLoading.value = true;
    isShowingSearchResults.value = true;
    _searchDebounce = Timer(const Duration(milliseconds: 1200), () {
      startSearch(allowEmpty: false);
    });
  }

  void clearSearch() {
    searchController.clear();
    searchText.value = '';
    isShowingSearchResults.value = false;
    searchProducts.clear();
    searchPage.value = 1;
    searchLastPage.value = 1;
    ensureDefaultProducts();
  }

  void activateNormalSearchMode() {
    isAiSearchMode.value = false;
  }

  void activateAiSearchMode() {
    isAiSearchMode.value = !isAiSearchMode.value;
    if (isAiSearchMode.value) {
      ensureSearchResults();
    } else {
      startSearch(allowEmpty: false);
    }
  }

  void clearAll() {
    clearSearch();
    selectedCategoryId.value = 0;
    selectedSubCategoryId.value = 0;
    selectedBrandId.value = 0;
    selectedProviderId.value = 0;
    priceRange.value = RangeValues(minPriceLimit.value, maxPriceLimit.value);
    _skipPriceFilterOnce = true;
    loadFilterData();
    Get.back();
  }

  void resetAllState({bool reloadFilters = true}) {
    selectedCategoryId.value = 0;
    selectedSubCategoryId.value = 0;
    selectedBrandId.value = 0;
    selectedProviderId.value = 0;
    subCategories.clear();
    searchProducts.clear();
    isShowingSearchResults.value = false;
    searchPage.value = 1;
    searchLastPage.value = 1;
    _lastSearchKey = '';
    _searchDebounce?.cancel();
    clearSearch();
    activateNormalSearchMode();
    priceRange.value = RangeValues(minPriceLimit.value, maxPriceLimit.value);
    if (reloadFilters) {
      _skipPriceFilterOnce = true;
      loadFilterData();
    }
    ensureDefaultProducts();
  }

  Future<void> loadDefaultProducts() async {
    isDefaultProductsLoading.value = true;
    try {
      final filter = ProductFilterModel(perPage: 10, page: 1);
      final response = await publicApi.getProduct(filter);
      if (response.status == true) {
        defaultProducts.assignAll(response.data?.listings ?? []);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isDefaultProductsLoading.value = false;
    }
  }

  void ensureDefaultProducts() {
    if (defaultProducts.isNotEmpty || isDefaultProductsLoading.value) return;
    loadDefaultProducts();
  }

  Future<void> loadFilterData() async {
    isFilterLoading.value = true;
    try {
      final filter = ModelForFilter(
        categoryId: selectedCategoryId.value > 0
            ? selectedCategoryId.value
            : null,
        subCategoryId: selectedSubCategoryId.value > 0
            ? selectedSubCategoryId.value
            : null,
        brandId: selectedBrandId.value > 0 ? selectedBrandId.value : null,
        providerId: selectedProviderId.value > 0
            ? selectedProviderId.value
            : null,
        minPrice: _skipPriceFilterOnce ? null : priceRange.value.start,
        maxPrice: _skipPriceFilterOnce ? null : priceRange.value.end,
      );
      final response = await publicApi.getFilterData(filter);
      if (response.status == true) {
        _skipPriceFilterOnce = false;
        categories.assignAll(response.data?.categories ?? []);
        brands.assignAll(response.data?.brands ?? []);
        providers.assignAll(response.data?.providers ?? []);
        _syncSubCategories();
        _syncPriceRange(response.data?.priceRange);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isFilterLoading.value = false;
    }
  }

  void selectCategory(int id) {
    if (selectedCategoryId.value == id) return;
    selectedCategoryId.value = id;
    selectedSubCategoryId.value = 0;
    _syncSubCategories();
    loadFilterData();
  }

  void selectSubCategory(int id) {
    if (selectedSubCategoryId.value == id) return;
    selectedSubCategoryId.value = id;
    loadFilterData();
  }

  void selectBrand(int id) {
    if (selectedBrandId.value == id) return;
    selectedBrandId.value = id;
    loadFilterData();
  }

  void selectProvider(int id) {
    if (selectedProviderId.value == id) return;
    selectedProviderId.value = id;
    loadFilterData();
  }

  void updatePriceRange(RangeValues values) {
    final min = minPriceLimit.value;
    final max = maxPriceLimit.value;
    final start = math.max(min, math.min(max, values.start));
    final end = math.max(min, math.min(max, values.end));
    priceRange.value = RangeValues(start, end);
  }

  void applyPriceRange() {
    loadFilterData();
  }

  void _syncSubCategories() {
    if (selectedCategoryId.value == 0) {
      subCategories.clear();
      return;
    }
    final category = categories.firstWhereOrNull(
      (item) => item.id == selectedCategoryId.value,
    );
    subCategories.assignAll(category?.children ?? []);
  }

  void _syncPriceRange(PriceRange? apiRange) {
    final minPrice = _toDouble(apiRange?.minPrice) ?? 1;
    final maxPrice = _toDouble(apiRange?.maxPrice) ?? 500000;
    minPriceLimit.value = minPrice;
    maxPriceLimit.value = maxPrice;
    priceRange.value = RangeValues(minPrice, maxPrice);
  }

  // ------------------------ Search Results API ------------------------
  void ensureSearchResults() {
    if (searchText.value.trim().isEmpty) return;
    final key = _buildSearchKey();
    if (_lastSearchKey == key) return;
    _lastSearchKey = key;
    startSearch(allowEmpty: false);
  }

  void startSearch({bool allowEmpty = true}) {
    if (!allowEmpty && searchText.value.trim().isEmpty) return;
    isShowingSearchResults.value = true;
    searchPage.value = 1;
    searchLastPage.value = 1;
    searchProducts.clear();
    loadSearchProducts();
  }

  Future<void> loadSearchProducts() async {
    final isFirstPage = searchPage.value == 1;
    if (isFirstPage) {
      isSearchLoading.value = true;
    } else {
      isSearchLoadingMore.value = true;
    }

    try {
      final filter = ProductFilterModel(
        perPage: 20,
        page: searchPage.value,
        search: isAiSearchMode.value ? null : searchText.value,
        categoryId: selectedCategoryId.value > 0
            ? selectedCategoryId.value
            : null,
        subCategoryId: selectedSubCategoryId.value > 0
            ? selectedSubCategoryId.value
            : null,
        brandId: selectedBrandId.value > 0 ? selectedBrandId.value : null,
        providerId: selectedProviderId.value > 0
            ? selectedProviderId.value
            : null,
        minPrice: priceRange.value.start,
        maxPrice: priceRange.value.end,
        aiSearch: isAiSearchMode.value ? searchText.value : null,
      );
      final response = await publicApi.getProduct(filter);
      if (response.status == true) {
        final items = response.data?.listings ?? [];
        if (isFirstPage) {
          searchProducts.assignAll(items);
        } else {
          searchProducts.addAll(items);
        }
        searchPage.value = response.meta?.currentPage ?? searchPage.value;
        searchLastPage.value = response.meta?.lastPage ?? searchLastPage.value;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isSearchLoading.value = false;
      isSearchLoadingMore.value = false;
    }
  }

  void loadMoreSearch() {
    if (searchPage.value >= searchLastPage.value) return;
    if (isSearchLoadingMore.value) return;
    searchPage.value += 1;
    loadSearchProducts();
  }

  String _buildSearchKey() {
    return '${isAiSearchMode.value}|${searchText.value}|${selectedCategoryId.value}|${selectedSubCategoryId.value}|${selectedBrandId.value}|${selectedProviderId.value}|${priceRange.value.start}-${priceRange.value.end}';
  }

  @override
  void onClose() {
    _searchDebounce?.cancel();
    searchFocusNode.dispose();
    searchController.dispose();
    super.onClose();
  }

  double? _toDouble(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final normalized = value.replaceAll(RegExp(r'[^0-9.\-]'), '');
    return double.tryParse(normalized);
  }
}
