import '../../../backend/secure_api_controller.dart';
import '../model/coupon_response_model.dart';

class PaymentOptionCouponHelper {
  final SecureApiController secureApiController;

  PaymentOptionCouponHelper({required this.secureApiController});

  Future<CouponResponseModel?> fetchCouponData({
    required String couponCode,
  }) async {
    final normalizedCode = couponCode.trim();
    if (normalizedCode.isEmpty) return null;

    await secureApiController.ensureInitialized();
    return secureApiController.api?.getCouponData(id: normalizedCode);
  }
}
