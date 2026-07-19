import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xanzu/common/controller/settings_controller/settings_controller.dart';
import 'package:xanzu/common/widgets/extension/string_extension.dart';
import 'package:xanzu/common/widgets/extension/translation_extension.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';
import 'package:xanzu/utils/constants/app_colors.dart';

import '../../../app/routes/routes.dart';
import '../../../backend/public_api.dart';
import '../../../common/controller/user_controller/user_controller.dart';
import '../../../common/model/local_product_attribute_model.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../../my_cart/controller/cart_controller.dart';
import '../../wishlist/controller/wishlist_controller.dart';
import '../model/product_details_response_model.dart';

class ProductDetailsController extends GetxController {
  final PublicApi publicApi;
  final UserController userController;
  final WishlistController wishlistController;
  final SettingsController settingsController;
  final HomeController homeController;

  ProductDetailsController({
    required this.publicApi,
    required this.userController,
    required this.wishlistController,
    required this.settingsController,
    required this.homeController,
  });

  final selectedStorage = ''.obs;
  final selectedColor = 0.obs;
  final quantity = 1.obs;
  final selectedTab = 0.obs;
  final PageController pageController = PageController();
  final TextEditingController reviewController = TextEditingController();
  final RxInt currentIndex = 0.obs;
  final isAddingReview = false.obs;
  final RxBool isLoading = false.obs;
  final Rxn<ProductDetailsData> product = Rxn<ProductDetailsData>();
  final RxList<String> galleryImages = <String>[].obs;
  final RxMap<String, String> selectedAttributes = <String, String>{}.obs;
  final RxList<String> attributeKeys = <String>[].obs;
  final RxnString editingCartItemId = RxnString();

  @override
  void onInit() {
    super.onInit();
    _captureEditState(Get.arguments);
    loadProductDetails();
  }

  void toggleAddingReview() {
    isAddingReview.value = !isAddingReview.value;
  }

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  void increaseQty() {
    final maxQty = availableQuantity;
    if (maxQty > 0 && quantity.value >= maxQty) return;
    quantity.value++;
  }

  void decreaseQty() {
    if (quantity.value > 1) quantity.value--;
  }

  Future<void> loadProductDetails() async {
    final productId = _resolveProductId(Get.arguments);
    if (productId == null) return;

    isLoading.value = true;
    try {
      final response = await publicApi.getProductDetails(productId);
      if (response.status == true) {
        product.value = response.data;
        _syncGallery(response.data?.galleryImages);
        _initAttributes(response.data?.attributes);
        _applyEditingSelections();
        _syncQuantityWithStock();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(e.toString());
      }
    } finally {
      isLoading.value = false;
    }
  }

  void _syncGallery(List<String>? images) {
    galleryImages.assignAll(images ?? []);
    currentIndex.value = 0;
    if (pageController.hasClients) {
      pageController.jumpToPage(0);
    }
  }

  void _initAttributes(Map<String, List<ProductAttributeOption>>? attributes) {
    selectedAttributes.clear();
    attributeKeys.assignAll(attributes?.keys.toList() ?? []);
    attributes?.forEach((key, value) {
      if (value.isNotEmpty) {
        selectedAttributes[key] = value.first.name ?? '';
      }
    });
  }

  void _captureEditState(dynamic args) {
    if (args is! Map) return;

    final cartItemId = args['cart_item_id']?.toString();
    if (cartItemId != null && cartItemId.isNotEmpty) {
      editingCartItemId.value = cartItemId;
    }
  }

  void _applyEditingSelections() {
    final args = Get.arguments;
    if (args is! Map) return;

    final selected = args['selected_attributes'];
    if (selected is Map) {
      selected.forEach((key, value) {
        final attributeKey = key.toString();
        final selectedValue = value.toString();
        final hasOption = (product.value?.attributes?[attributeKey] ?? []).any(
          (option) => option.name == selectedValue,
        );

        if (hasOption) {
          selectedAttributes[attributeKey] = selectedValue;
        }
      });
      selectedAttributes.refresh();
    }

    final passedQuantity = int.tryParse(args['quantity']?.toString() ?? '');
    if (passedQuantity != null && passedQuantity > 0) {
      quantity.value = passedQuantity;
    }
  }

  void selectAttribute(String key, String value) {
    selectedAttributes[key] = value;
    selectedAttributes.refresh();
    _syncQuantityWithStock();
  }

  ProductAttributeOption? selectedOptionFor(String key) {
    final selectedValue = selectedAttributes[key];
    final options = product.value?.attributes?[key] ?? [];
    for (final option in options) {
      if (option.name == selectedValue) {
        return option;
      }
    }
    return null;
  }

  List<ProductAttributeOption> get selectedAttributeOptions {
    return attributeKeys
        .map(selectedOptionFor)
        .whereType<ProductAttributeOption>()
        .toList();
  }

  List<String> get selectedAttributeIds {
    return selectedAttributeOptions
        .map((option) => option.id)
        .whereType<int>()
        .map((id) => id.toString())
        .toList();
  }

  double get baseFinalPrice {
    return _parseAmount(product.value?.finalPrice ?? product.value?.price);
  }

  double get selectedAttributesPrice {
    return selectedAttributeOptions.fold(
      0,
      (sum, option) => sum + _parseAmount(option.finalPrice ?? option.price),
    );
  }

  double get baseOriginalPrice {
    return _parseAmount(product.value?.price ?? product.value?.finalPrice);
  }

  double get selectedAttributesOriginalPrice {
    return selectedAttributeOptions.fold(
      0,
      (sum, option) => sum + _parseAmount(option.price ?? option.finalPrice),
    );
  }

  double get unitFinalPrice {
    return baseFinalPrice + selectedAttributesPrice;
  }

  double get totalFinalPrice {
    return unitFinalPrice * quantity.value;
  }

  double get unitOriginalPrice {
    return baseOriginalPrice + selectedAttributesOriginalPrice;
  }

  double get totalOriginalPrice {
    return unitOriginalPrice * quantity.value;
  }

  String get totalFinalPriceText {
    return totalFinalPrice.toPriceText();
  }

  String get totalBnplFinalText {
    final amount = totalFinalPrice + deliveryCharge;
    return amount.toPriceText();
  }

  double get deliveryCharge {
    final shippingInfo = product.value?.shippingInfo;
    final charge = _parseAmount(shippingInfo?.charge);
    final chargeType = shippingInfo?.chargeType?.trim().toLowerCase() ?? '';

    if (charge <= 0) return 0.0;
    if (chargeType == 'percentage') {
      return (charge / 100) * totalFinalPrice;
    }

    return charge * quantity.value;
  }

  String get deliveryChargeText {
    return deliveryCharge.toPriceText();
  }

  String get totalOriginalPriceText {
    return totalOriginalPrice.toPriceText();
  }

  bool get hasAnyDiscount {
    final hasProductDiscount = product.value?.hasDiscount == true;
    final hasAttributeDiscount = selectedAttributeOptions.any(
      (option) => option.hasDiscount == true,
    );

    return hasProductDiscount || hasAttributeDiscount;
  }

  int get availableQuantity {
    final productQty = product.value?.quantity ?? 0;
    if (productQty <= 0) return 0;

    final attributeQtyList = selectedAttributeOptions
        .map((option) => option.qty ?? 0)
        .toList();

    if (attributeQtyList.isEmpty) {
      return productQty;
    }

    return attributeQtyList.fold(
      productQty,
      (currentMin, qty) => qty < currentMin ? qty : currentMin,
    );
  }

  bool get isOutOfStock {
    return availableQuantity <= 0;
  }

  String? get redirectUrl {
    final url = product.value?.redirectUrl?.trim();
    return url == null || url.isEmpty ? null : url;
  }

  bool get hasRedirectUrl {
    return redirectUrl != null;
  }

  String get stockLabel {
    return isOutOfStock
        ? 'productDetails.outOfStock'.trns()
        : '$availableQuantity ${"productDetails.inStock".trns()}';
  }

  void _syncQuantityWithStock() {
    if (isOutOfStock) {
      quantity.value = 1;
      return;
    }

    if (quantity.value > availableQuantity) {
      quantity.value = availableQuantity;
    }

    if (quantity.value < 1) {
      quantity.value = 1;
    }
  }

  String descriptionText() {
    final raw = product.value?.description ?? '';
    return raw.replaceAll(RegExp(r'<[^>]*>'), '').replaceAll('&nbsp;', ' ');
  }

  Future<void> toggleWishlist() async {
    final details = product.value;
    if (details == null) return;

    final productId = details.id?.toString() ?? '';
    if (productId.isEmpty) return;

    final image = details.galleryImages?.isNotEmpty == true
        ? details.galleryImages!.first
        : '';

    await wishlistController.toggleFavorite(
      wishlistController.fromProduct(
        id: productId,
        title: details.productName ?? '',
        image: image,
        price: details.finalPrice ?? details.price ?? '0.00',
        charge: details.shippingInfo?.charge ?? '0.00',
        chargeType: details.shippingInfo?.chargeType ?? 'fixed',
        redirectUrl: details.redirectUrl,
        type: details.type ?? '',
        oldPrice: details.hasDiscount == true ? details.price : null,
        discountText: details.discountText,
        hasDiscount: details.hasDiscount ?? false,
        quantity: details.quantity ?? 0,
        attributes: LocalProductAttributeMapper.fromProductAttributes(
          details.attributes,
        ),
      ),
    );
  }

  bool isFavorite() {
    final productId = product.value?.id?.toString() ?? '';
    if (productId.isEmpty) return false;
    return wishlistController.isFavorite(productId);
  }

  Future<void> gotoSplitPayment() async {
    final hasAccess = await userController.hasAuthorizedAccess();
    if (!hasAccess) {
      Get.toNamed(BaseRoute.loginOrSignUpRequired);
      return;
    }

    if (!homeController.isBnplActive) {
      ToastService.showError('kycVerification.withoutBnpl'.trns());
      return;
    }

    if (!_validatePurchaseAvailability()) return;

    Get.toNamed(
      BaseRoute.allPaymentOption,
      arguments: {
        'amount': totalBnplFinalText,
        "product_price": totalFinalPriceText,
        'checkout_items': [_checkoutItemPayload()],
      },
    );
  }

  Future<void> gotoFullPayment() async {
    if (homeController.kycNotVerified && !homeController.isPurchaseKycActive) {
      ToastService.showError('kycVerification.withoutKyc'.trns());
      return;
    }
    if (!_validatePurchaseAvailability()) return;
    if (kDebugMode) {
      debugPrint("total final price: $totalFinalPriceText");
    }
    await userController.handleProtectedNavigation(
      BaseRoute.paymentOption,
      arguments: {
        'amount': totalFinalPriceText,
        'delivery_charge': deliveryChargeText,
        'isBnpl': false,
        'checkout_items': [_checkoutItemPayload()],
      },
    );
  }

  Future<void> addToCart() async {
    if (!_validatePurchaseAvailability()) return;

    final details = product.value;
    if (details == null) return;

    final productId = details.id?.toString() ?? '';
    if (productId.isEmpty) return;

    final image = details.galleryImages?.isNotEmpty == true
        ? details.galleryImages!.first
        : '';

    final cartController = Get.find<CartController>();
    final previousCartItemId = editingCartItemId.value;
    if (previousCartItemId != null && previousCartItemId.isNotEmpty) {
      await cartController.removeItemById(previousCartItemId);
      editingCartItemId.value = null;
    }

    await cartController.addToCart(
      cartController.fromProduct(
        id: productId,
        title: details.productName ?? '',
        image: image,
        type: details.type ?? '',
        price: totalFinalPriceText,
        deliveryCharge: deliveryChargeText,
        selectedAttributes: Map<String, String>.from(selectedAttributes),
        selectedAttributeIds: selectedAttributeIds,
        availableQuantity: availableQuantity,
        quantity: quantity.value,
      ),
    );

    Get.toNamed(BaseRoute.cart);

    ToastService.showSuccess(
      'productDetails.addedToCart'.trns(),
      bgColor: AppColors.textPrimary,
    );
  }

  Map<String, dynamic> _checkoutItemPayload() {
    return {
      'listing_id': product.value?.id,
      'title': product.value?.productName ?? '',
      'quantity': quantity.value,
      'selected_attribute_ids': selectedAttributeIds,
    };
  }

  bool _validatePurchaseAvailability() {
    if (isOutOfStock) {
      ToastService.showError('productDetails.stockOut'.trns());
      return false;
    }

    if (quantity.value > availableQuantity) {
      ToastService.showError('productDetails.insufficientStock'.trns());
      return false;
    }
    return true;
  }

  double _parseAmount(String? value) {
    if (value == null || value.trim().isEmpty) return 0;
    return double.tryParse(value.replaceAll(',', '').trim()) ?? 0;
  }

  int? _resolveProductId(dynamic args) {
    if (args is Map && args['id'] != null) {
      return int.tryParse(args['id'].toString());
    }
    if (args is int) return args;
    if (args is String) return int.tryParse(args);
    return null;
  }
}
