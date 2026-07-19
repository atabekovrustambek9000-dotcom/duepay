import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';
import 'package:xanzu/presentation/my_order/model/all_order_response_model.dart';

import '../../../app/routes/routes.dart';
import '../../../backend/secure_api_controller.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../model/oder_status_model.dart';

class MyOrderController extends GetxController {
  final SecureApiController secureApiController;
  final HomeController homeController;

  MyOrderController({
    required this.secureApiController,
    required this.homeController,
  });

  RxBool backToHome = false.obs;
  final RxInt selectedTab = 0.obs;
  final ratings = <int, RxInt>{};
  final TextEditingController reviewController = TextEditingController();
  final TextEditingController orderIdController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final RxString selectedStatus = ''.obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxList<Order> orders = <Order>[].obs;
  final RxSet<String> expandedOrderIds = <String>{}.obs;
  final RxInt currentPage = 1.obs;
  final RxInt lastPage = 1.obs;
  final int perPage = 10;

  final List<OrderStatusItem> orderStatusItems = const [
    OrderStatusItem(label: 'All', value: null),
    OrderStatusItem(label: 'Pending', value: 'pending'),
    OrderStatusItem(label: 'Success', value: 'payment_success'),
    OrderStatusItem(label: 'Waiting', value: 'waiting_for_delivery'),
    OrderStatusItem(label: 'Delivered', value: 'delivered'),
    OrderStatusItem(label: 'Completed', value: 'completed'),
    OrderStatusItem(label: 'Cancelled', value: 'cancelled'),
    OrderStatusItem(label: 'Failed', value: 'failed'),
    OrderStatusItem(label: 'Refunded', value: 'refunded'),
  ];

  @override
  void onInit() {
    super.onInit();
    loadOrders(reset: true);
    _initScrollListener();
    if (Get.arguments != null &&
        Get.arguments is bool &&
        Get.arguments == true) {
      backToHome.value = true;
    }
  }

  RxInt ratingFor(int index) {
    ratings.putIfAbsent(index, () => 0.obs);
    return ratings[index]!;
  }

  Future<void> loadOrders({bool reset = false}) async {
    if (reset) {
      currentPage.value = 1;
      lastPage.value = 1;
      orders.clear();
      expandedOrderIds.clear();
      isLoading.value = true;
    } else {
      if (isLoadingMore.value || currentPage.value >= lastPage.value) return;
      currentPage.value += 1;
      isLoadingMore.value = true;
    }

    try {
      await secureApiController.ensureInitialized();
      final orderNumber = int.tryParse(orderIdController.text.trim());
      final response = await secureApiController.api!.getOrderList(
        status: selectedStatus.value.isEmpty ? null : selectedStatus.value,
        orderNumber: orderNumber,
        page: currentPage.value,
        perPage: perPage,
      );

      if (response.status == true) {
        final items = response.data ?? <Order>[];
        currentPage.value = response.meta?.currentPage ?? currentPage.value;
        lastPage.value = response.meta?.lastPage ?? lastPage.value;

        if (reset) {
          orders.assignAll(items);
        } else {
          orders.addAll(items);
        }
      } else if (reset) {
        orders.clear();
      }
    } catch (e) {
      if (reset) {
        orders.clear();
      } else {
        currentPage.value = currentPage.value > 1 ? currentPage.value - 1 : 1;
      }
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  void selectTab(int index) {
    if (index < 0 || index >= orderStatusItems.length) return;
    selectedTab.value = index;
    selectedStatus.value = orderStatusItems[index].value ?? '';
    loadOrders(reset: true);
  }

  void toggleFilterStatus(String? value) {
    selectedStatus.value = selectedStatus.value == (value ?? '')
        ? ''
        : (value ?? '');
  }

  Future<void> applyFilters() async {
    final matchedIndex = orderStatusItems.indexWhere(
      (item) => (item.value ?? '') == selectedStatus.value,
    );
    selectedTab.value = matchedIndex == -1 ? 0 : matchedIndex;
    await loadOrders(reset: true);
    Get.back();
  }

  void loadMoreOrders() {
    loadOrders();
  }

  bool isExpanded(String orderId) {
    return expandedOrderIds.contains(orderId);
  }

  void toggleOrderExpansion(String orderId) {
    if (expandedOrderIds.contains(orderId)) {
      expandedOrderIds.remove(orderId);
      return;
    }
    expandedOrderIds.add(orderId);
  }

  void onTapOrderCard(Order order) {
    Get.toNamed(BaseRoute.orderDetails, arguments: order.orderNumber);
  }

  void _initScrollListener() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        loadMoreOrders();
      }
    });
  }

  Future<void> cancelOrder(String orderId) async {
    try {
      await secureApiController.ensureInitialized();
      final response = await secureApiController.api!.cancelOrder(
        id: int.tryParse(orderId.replaceAll('#', '')) ?? 0,
      );
      if (response.status == true) {
        ToastService.showSuccess(response.message ?? '');
        loadOrders(reset: true);
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    reviewController.dispose();
    orderIdController.dispose();
    super.onClose();
  }
}
