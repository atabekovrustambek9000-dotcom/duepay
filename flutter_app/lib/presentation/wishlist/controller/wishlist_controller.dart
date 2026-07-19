import 'package:get/get.dart';

import '../../../common/model/local_product_attribute_model.dart';
import '../../../service/hive_wishlist_storage_service.dart';
import '../model/wishlist_model.dart';

class WishlistController extends GetxController {
  final HiveWishlistStorageService storageService;

  WishlistController({required this.storageService});

  final wishlistItems = <WishlistItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadWishlist();
  }

  Future<void> loadWishlist() async {
    final items = await storageService.getItems();
    wishlistItems.assignAll(items);
  }

  bool isFavorite(String id) {
    return wishlistItems.any((item) => item.id == id);
  }

  Future<void> toggleFavorite(WishlistItem item) async {
    final exists = isFavorite(item.id);
    if (exists) {
      await storageService.removeItem(item.id);
      wishlistItems.removeWhere((stored) => stored.id == item.id);
    } else {
      await storageService.addItem(item);
      wishlistItems.add(item);
    }
  }

  Future<void> removeItem(WishlistItem item) async {
    await storageService.removeItem(item.id);
    wishlistItems.removeWhere((stored) => stored.id == item.id);
  }

  WishlistItem fromProduct({
    required String id,
    required String title,
    required String image,
    required String price,
    required String type,
    required String charge,
    required String chargeType,
    String? oldPrice,
    String? discountText,
    String? redirectUrl,
    bool hasDiscount = false,
    int quantity = 0,
    Map<String, List<LocalProductAttributeOption>> attributes = const {},
  }) {
    return WishlistItem(
      id: id,
      title: title,
      image: image,
      type: type,
      price: price,
      charge: charge,
      chargeType: chargeType,
      redirectUrl: redirectUrl,
      oldPrice: oldPrice,
      discountText: discountText,
      hasDiscount: hasDiscount,
      quantity: quantity,
      attributes: Map<String, List<LocalProductAttributeOption>>.from(
        attributes,
      ),
      isFavorite: true,
    );
  }

  double calculateDeliveryCharge({
    required String amount,
    required String? charge,
    required String? chargeType,
  }) {
    final totalAmount = _parseAmount(amount);
    final chargeAmount = _parseAmount(charge);
    final normalizedChargeType = chargeType?.trim().toLowerCase() ?? '';

    if (chargeAmount <= 0) {
      return 0.0;
    }

    if (normalizedChargeType == 'percentage') {
      return (chargeAmount / 100) * totalAmount;
    }

    return chargeAmount;
  }

  String calculateDeliveryChargeText({
    required String amount,
    required String? charge,
    required String? chargeType,
  }) {
    return calculateDeliveryCharge(
      amount: amount,
      charge: charge,
      chargeType: chargeType,
    ).toStringAsFixed(2);
  }

  double _parseAmount(String? value) {
    if (value == null || value.trim().isEmpty) return 0.0;
    return double.tryParse(value.replaceAll(',', '').trim()) ?? 0.0;
  }
}
