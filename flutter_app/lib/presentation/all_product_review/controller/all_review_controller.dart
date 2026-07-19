import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:xanzu/backend/public_api.dart';
import '../../product_details/model/product_details_response_model.dart';
import '../model/product_review_details_response_model.dart';

class AllReviewController extends GetxController {
  final PublicApi publicApi;
  final int productId;
  final String title;

  AllReviewController({
    required this.publicApi,
    required this.productId,
    required this.title,
  });

  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxList<Review> reviews = <Review>[].obs;
  final Rxn<Reviews> summary = Rxn<Reviews>();
  final RxString reviewSummaryHtml = ''.obs;
  final RxInt page = 1.obs;
  final RxInt lastPage = 1.obs;

  @override
  void onInit() {
    super.onInit();
    loadReviews(reset: true);
  }

  Future<void> loadReviews({bool reset = false}) async {
    if (reset) {
      page.value = 1;
      lastPage.value = 1;
      reviews.clear();
      summary.value = null;
      reviewSummaryHtml.value = '';
    }

    if (reset) {
      isLoading.value = true;
    } else {
      isLoadingMore.value = true;
    }

    try {
      final response = await publicApi.getProductReview(
        productId,
        page: page.value,
      );
      if (response.status == true) {
        final data = response.data;
        final items = data?.reviews ?? [];
        if (reset) {
          reviews.assignAll(items);
        } else {
          reviews.addAll(items);
        }
        page.value = response.meta?.currentPage ?? page.value;
        lastPage.value = response.meta?.lastPage ?? lastPage.value;
        reviewSummaryHtml.value = data?.reviewSummary ?? '';
        _updateSummary(data);
      }
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  void onScroll(ScrollMetrics metrics) {
    if (metrics.pixels >= metrics.maxScrollExtent - 200) {
      loadMore();
    }
  }

  void loadMore() {
    if (isLoadingMore.value) return;
    if (page.value >= lastPage.value) return;
    page.value += 1;
    loadReviews();
  }

  void _updateSummary(Data? data) {
    final total = data?.totalReviews ?? 0;
    final counts = List<int>.filled(5, 0);
    data?.reviewCountByRating?.forEach((key, value) {
      final star = int.tryParse(key);
      if (star != null && star >= 1 && star <= 5) {
        counts[star - 1] = value;
      }
    });
    double average = 0;
    if (total > 0) {
      int sum = 0;
      for (var i = 0; i < counts.length; i++) {
        sum += (i + 1) * counts[i];
      }
      average = sum / total;
    }
    summary.value = Reviews(
      average: average,
      total: total,
      countByRating: counts,
    );
  }
}
