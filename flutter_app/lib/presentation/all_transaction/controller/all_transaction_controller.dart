import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../backend/secure_api_controller.dart';
import '../../home/controller/home_controller.dart';
import '../model/all_transaction_response_model.dart';
import '../model/all_transaction_type.dart';
import '../model/transaciton_status_item.dart';

class AllTransactionController extends GetxController {
  SecureApiController secureApiController;
  final HomeController homeController;

  AllTransactionController({
    required this.secureApiController,
    required this.homeController,
  });

  // --------------
  // OBSERVED VARS
  // --------------
  final transactionsType = <TransactionType>[].obs;
  Rxn<TransactionType> selectedType = Rxn<TransactionType>();
  final transactions = <Transaction>[].obs;
  final List<TransactionStatusItem> transactionStatusList =
      TransactionStatusMapper.items;
  final Rxn<String> selectedStatus = Rxn<String>();

  final isFirstLoad = true.obs;
  final isLoadMore = false.obs;
  final isLoading = false.obs;
  int currentPage = 1;
  bool hasMore = true;
  final ScrollController scrollController = ScrollController();

  // -----------------
  // FILTER VARS
  // -----------------
  final queryController = TextEditingController();
  final dateRangeController = TextEditingController();
  final Rx<DateTime?> startDate = Rx<DateTime?>(null);
  final Rx<DateTime?> endDate = Rx<DateTime?>(null);

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
    scrollController.addListener(_scrollListener);
  }

  @override
  void onClose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    queryController.dispose();
    dateRangeController.dispose();
    super.onClose();
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200 &&
        hasMore &&
        !isLoadMore.value) {
      getTransactionData(isLoadMore: true);
    }
  }

  Future<void> loadInitialData() async {
    isFirstLoad.value = true;
    await secureApiController.ensureInitialized();
    await _fetchTransactionTypes();
    await getTransactionData();
    isFirstLoad.value = false;
  }

  Future<void> refreshData() async {
    try {
      isFirstLoad.value = true;
      await _fetchTransactionTypes();
      await getTransactionData();
    } finally {
      isFirstLoad.value = false;
    }
  }

  Future<void> _fetchTransactionTypes() async {
    try {
      final response = await secureApiController.api!.getTransactionType();
      if (response.status == true) {
        List<TransactionType> types = response.data ?? [];
        transactionsType.assignAll([...types]);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    }
  }

  void selectTransactionType(TransactionType type) {
    selectedType.value = type;
  }

  Future<void> getTransactionData({bool isLoadMore = false}) async {
    if (isLoadMore) {
      this.isLoadMore.value = true;
    } else {
      currentPage = 1;
      hasMore = true;
      transactions.clear();
    }

    if (!hasMore) {
      this.isLoadMore.value = false;
      return;
    }

    try {
      final response = await secureApiController.api!.getAllTransaction(
        page: currentPage,
        perPage: 10,
        type: selectedType.value?.name,
        query: queryController.text,
        status: selectedStatus.value,
        date: formattedDateRange,
      );

      if (response.status == true) {
        final newTransactions = response.data?.transactions ?? [];
        if (newTransactions.isNotEmpty) {
          transactions.addAll(newTransactions);
          currentPage++;
          if (newTransactions.length < 10) {
            hasMore = false;
          }
        } else {
          hasMore = false;
        }
      } else {
        hasMore = false;
      }
    } catch (_) {
      hasMore = false;
    } finally {
      if (isLoadMore) {
        this.isLoadMore.value = false;
      }
    }
  }

  void applyFilters() {
    Get.back();
    isFirstLoad.value = true;
    getTransactionData().then((_) {
      isFirstLoad.value = false;
    });
  }

  void resetFilters({bool shouldApply = true}) {
    queryController.clear();
    dateRangeController.clear();
    selectedType.value = null;
    selectedStatus.value = null;
    startDate.value = null;
    endDate.value = null;
    if (shouldApply) {
      applyFilters();
    }
  }

  // date formatter
  String? get formattedDateRange {
    if (startDate.value == null || endDate.value == null) return null;

    final from = DateFormat('yyyy-MM-dd').format(startDate.value!);
    final to = DateFormat('yyyy-MM-dd').format(endDate.value!);

    return '$from to $to';
  }

  // date range picker
  Future<void> selectDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      initialDateRange: startDate.value != null && endDate.value != null
          ? DateTimeRange(start: startDate.value!, end: endDate.value!)
          : null,
    );

    if (picked != null) {
      startDate.value = picked.start;
      endDate.value = picked.end;

      dateRangeController.text =
          '${DateFormat('yyyy-MM-dd').format(picked.start)}'
          ' to '
          '${DateFormat('yyyy-MM-dd').format(picked.end)}';
    }
  }
}
