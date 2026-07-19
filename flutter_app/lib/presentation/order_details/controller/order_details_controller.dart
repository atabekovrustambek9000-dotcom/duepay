import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/common/widgets/webview_screen/webview_screen.dart';
import 'package:xanzu/utils/snackbar/snackbar_helper.dart';

import '../../../backend/secure_api_controller.dart';
import '../model/order_details_response_model.dart';

enum OrderStepStatus { completed, current, pending }

class OrderStep {
  final String title;
  final String subtitle;
  final OrderStepStatus status;

  OrderStep({
    required this.title,
    required this.subtitle,
    required this.status,
  });
}

class OrderDetailsController extends GetxController {
  final SecureApiController secureApiController;

  OrderDetailsController({required this.secureApiController});

  final isExpanded = true.obs;
  final isLoading = false.obs;
  final orderDetails = Rxn<Data>();
  final steps = <OrderStep>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadOrderDetails();
  }

  void toggleSteps() {
    isExpanded.toggle();
  }

  Future<void> loadOrderDetails() async {
    final orderId = _resolveOrderId(Get.arguments);
    if (orderId == null || orderId.isEmpty) {
      orderDetails.value = null;
      steps.clear();
      return;
    }

    isLoading.value = true;
    try {
      await secureApiController.ensureInitialized();
      final response = await secureApiController.api!.getOrderDetails(
        id: orderId,
      );

      if (response.status == true) {
        orderDetails.value = response.data;
        _buildSteps(response.data);
      } else {
        orderDetails.value = null;
        steps.clear();
      }
    } catch (e) {
      orderDetails.value = null;
      steps.clear();
      if (kDebugMode) {
        debugPrint(' the error is $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Map<String, String> get summary {
    final details = orderDetails.value;
    final transaction = details?.transaction;

    return {
      'order_details.summaryOrderId'.trns():
          '#${details?.orderNumber ?? details?.id ?? ''}',
      'order_details.summaryDate'.trns(): details?.orderDate ?? '--',
      'order_details.summaryStatus'.trns(): _statusLabel(details?.status),
      'order_details.summaryPaymentMethod'.trns(): transaction?.method ?? '--',
      if (details?.isBnpl == true)
        'order_details.summaryBnplPayment'.trns():
            '${details?.totalInstallments ?? 0} / ${details?.paidInstallments ?? 0} ${'order_details.paymentsPaid'.trns()}',
      'order_details.summaryDeliveryCharge'.trns(): _moneyText(
        details?.finalShippingCharge,
      ),
      'order_details.summaryAmount'.trns(): _moneyText(
        details?.subtotal?.toPriceText(),
      ),
      'order_details.summaryDiscount'.trns(): _moneyText(
        details?.discountAmount?.toPriceText(),
      ),
      'order_details.summaryTotal'.trns(): _moneyText(
        details?.totalPrice?.toPriceText(),
      ),
    };
  }

  String get orderTitle {
    final details = orderDetails.value;
    return '#${details?.orderNumber ?? details?.id ?? ''}';
  }

  void copyToClipboard() {
    Clipboard.setData(
      ClipboardData(text: orderDetails.value?.orderNumber.toString() ?? ''),
    );
    ToastService.showSuccess('order_details.copied'.trns());
  }

  void copyDeliveredItem(String text) {
    final normalizedText = text.trim();
    if (normalizedText.isEmpty) return;

    Clipboard.setData(ClipboardData(text: normalizedText));
    ToastService.showSuccess('order_details.copied'.trns());
  }

  String get estimatedDeliveryText {
    final delivery = orderDetails.value?.deliveryInfo;
    if (delivery?.estimatedDelivery?.isNotEmpty == true) {
      return delivery!.estimatedDelivery!;
    }

    final from = delivery?.estimatedDeliveryFrom;
    final to = delivery?.estimatedDeliveryTo;
    if (from != null && to != null) {
      return '${_formatDate(from.toString())} - ${_formatDate(to.toString())}';
    }

    return '--';
  }

  String get courierName {
    return orderDetails.value?.deliveryInfo?.courier?.name ?? '--';
  }

  String get trackingId {
    return orderDetails.value?.deliveryInfo?.trackingNumber ?? '--';
  }

  String get trackingLink {
    return orderDetails.value?.deliveryInfo?.trackingLink ?? '';
  }

  String get pickupAddress {
    return orderDetails.value?.deliveryInfo?.warehouseAddress ?? '--';
  }

  String get deliveryAddress {
    return orderDetails.value?.shippingAddress?.address ?? '--';
  }

  String get orderStatus {
    return orderDetails.value?.status ?? '';
  }

  bool get shouldShowDeliveryTime {
    return orderDetails.value?.deliveryInfo?.showDeliveryDate == true;
  }

  bool get shouldShowCourierInfo {
    return orderDetails.value?.deliveryInfo?.courier != null;
  }

  bool get shouldShowTrackingSteps {
    final status = orderStatus;
    return status == 'waiting_for_delivery' ||
        status == 'delivered' ||
        status == 'completed';
  }

  bool get shouldShowReviewButton {
    final status = orderDetails.value?.status ?? '';
    return status == 'delivered' || status == 'completed';
  }

  Data? get details => orderDetails.value;

  void openTrackingLink() {
    if (trackingLink.isEmpty) return;
    Get.to(
      () => WebViewScreen(
        paymentUrl: trackingLink,
        title: 'order_details.courierTracking'.trns(),
      ),
    );
  }

  void _buildSteps(Data? details) {
    if (!shouldShowTrackingSteps) {
      steps.clear();
      return;
    }

    final orderStatus = details?.status ?? '';
    final warehouseAddress =
        details?.deliveryInfo?.warehouseAddress ??
        'order_details.warehouse'.trns();
    final shippingAddress =
        details?.shippingAddress?.address ?? 'order_details.destination'.trns();

    final onTheWayStatus = _isOnTheWay(orderStatus)
        ? OrderStepStatus.current
        : _isDelivered(orderStatus)
        ? OrderStepStatus.completed
        : OrderStepStatus.pending;

    final deliveredStatus = _isDelivered(orderStatus)
        ? OrderStepStatus.completed
        : OrderStepStatus.pending;

    steps.assignAll([
      OrderStep(
        title: 'order_details.pickup'.trns(),
        subtitle: warehouseAddress,
        status: OrderStepStatus.completed,
      ),
      OrderStep(
        title: 'order_details.onTheWay'.trns(),
        subtitle:
            details?.deliveryInfo?.trackingLink ??
            'order_details.courierOnTheWay'.trns(),
        status: onTheWayStatus,
      ),
      OrderStep(
        title: 'order_details.delivered'.trns(),
        subtitle: shippingAddress,
        status: deliveredStatus,
      ),
    ]);
  }

  bool _isOnTheWay(String status) {
    return status == 'waiting_for_delivery' ||
        status == 'delivered' ||
        status == 'completed';
  }

  bool _isDelivered(String status) {
    return status == 'delivered' || status == 'completed';
  }

  String _moneyText(String? value) {
    if (value == null || value.isEmpty) {
      return '\$0.00';
    }

    return '\$$value';
  }

  String _statusLabel(String? status) {
    switch (status) {
      case 'payment_success':
        return 'order_details.statusActive'.trns();
      case 'waiting_for_delivery':
        return 'order_details.statusWaiting'.trns();
      case 'delivered':
        return 'order_details.statusDelivered'.trns();
      case 'completed':
        return 'order_details.statusCompleted'.trns();
      case 'cancelled':
        return 'order_details.statusCancelled'.trns();
      case 'failed':
        return 'order_details.statusFailed'.trns();
      case 'refunded':
        return 'order_details.statusRefunded'.trns();
      case 'pending':
      default:
        return 'order_details.statusPending'.trns();
    }
  }

  String _formatDate(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return value;
    return '${date.day}/${date.month}/${date.year}';
  }

  String? _resolveOrderId(dynamic args) {
    if (args == null) return null;
    if (args is Map && args['id'] != null) {
      return args['id'].toString();
    }

    final rawValue = args.toString().replaceAll('#', '').trim();
    return rawValue.isEmpty ? null : rawValue;
  }
}
