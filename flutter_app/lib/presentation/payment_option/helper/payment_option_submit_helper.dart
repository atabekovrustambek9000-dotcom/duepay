import 'package:get/get.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/success_page/common_success_page.dart';
import '../../../common/widgets/webview_screen/webview_screen.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../model/order_now_request_model.dart';
import '../model/payment_response_model.dart';

class PaymentOptionSubmitHelper {
  static OrderNowRequestModel buildOrderRequest({
    required List<OrderNowItem> checkoutItems,
    required dynamic shippingAddress,
    required String couponCode,
    required bool isBnpl,
    required dynamic selectedSplit,
    required bool isWalletSelected,
    required dynamic selectedGatewayMethod,
    required Map<String, dynamic> selectedGatewayPayload,
  }) {
    return OrderNowRequestModel(
      items: checkoutItems,
      shippingAddress: shippingAddress,
      couponCode: couponCode.trim(),
      paymentMode: isBnpl ? 'bnpl' : 'gateway',
      splitId: isBnpl ? selectedSplit?.id : null,
      gatewayCode: isBnpl
          ? null
          : (isWalletSelected ? 'balance' : selectedGatewayMethod?.gatewayCode),
      customFields: isBnpl || isWalletSelected
          ? const {}
          : selectedGatewayPayload,
    );
  }

  static bool isSuccessResponse(PaymentResponseModel? response) {
    return response?.status == true ||
        response?.statusCode == 200 ||
        response?.data?.order != null;
  }

  static Future<void> handleSuccessfulOrder(
    PaymentResponseModel? response,
  ) async {
    final paymentUrl = response?.data?.paymentUrl?.trim() ?? '';
    final paymentStatus =
        response?.data?.order?.paymentStatus?.toString().trim().toLowerCase() ??
        '';
    final status =
        response?.data?.order?.status?.toString().trim().toLowerCase() ?? '';

    if (paymentUrl.isNotEmpty && !_isPaidStatus(paymentStatus)) {
      final result = await Get.to<Map<String, dynamic>>(
        () => WebViewScreen(
          paymentUrl: paymentUrl,
          title: 'paymentOptions.payment'.trns(),
        ),
      );

      if (result != null && result['status'] == true) {
        navigateToSuccessScreen(
          PaymentResponseModel.fromJson(result['data']),
          paymentStatus,
          'success',
        );
        return;
      }

      ToastService.showError('paymentOptions.paymentIncomplete'.trns());
      return;
    }

    navigateToSuccessScreen(response, paymentStatus, status);
  }

  static void navigateToSuccessScreen(
    PaymentResponseModel? response,
    String paymentStatus,
    String status,
  ) {
    Get.off(
      () => CommonSuccessPage(
        title: response?.message ?? '',
        subTitle: _successSubtitle(paymentStatus),
        status: _successPageStatus(status),
        onPressed: () => Get.offAllNamed(BaseRoute.myOrder, arguments: true),
      ),
    );
  }

  static bool _isPaidStatus(String paymentStatus) {
    return paymentStatus == 'success' ||
        paymentStatus == 'payment_success' ||
        paymentStatus == 'completed' ||
        paymentStatus == 'paid';
  }

  static String _successSubtitle(String paymentStatus) {
    if (_isPaidStatus(paymentStatus)) {
      return 'commonSuccess.defaultSubtitle'.trns();
    }

    return 'paymentOptions.orderPlacedSuccess'.trns();
  }

  static String _successPageStatus(String paymentStatus) {
    return _isPaidStatus(paymentStatus) ? 'success' : 'pending';
  }
}
