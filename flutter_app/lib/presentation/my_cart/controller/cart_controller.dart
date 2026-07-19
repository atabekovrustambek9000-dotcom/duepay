import 'package:get/get.dart';
import 'package:xanzu/common/controller/user_controller/user_controller.dart';
import 'package:xanzu/common/controller/settings_controller/settings_controller.dart';
import 'package:xanzu/presentation/home/controller/home_controller.dart';

import '../../../app/routes/routes.dart';
import '../../../common/widgets/extension/translation_extension.dart';
import '../../../service/hive_cart_storage_service.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../model/cart_item.dart';

class CartController extends GetxController {
  final HiveCartStorageService storageService;

  CartController({required this.storageService});

  final cartItems = <CartItem>[].obs;
  final selectedItemIds = <String>{}.obs;
  final HomeController controller = Get.find<HomeController>();
  final UserController userController = Get.find<UserController>();
  final SettingsController settingsController = Get.find<SettingsController>();

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    final items = await storageService.getItems();
    cartItems.assignAll(items);
    _syncSelectedItems();
  }

  Future<void> addToCart(CartItem item) async {
    if (item.availableQuantity > 0 && item.quantity > item.availableQuantity) {
      ToastService.showError('myCart.moreThanStock'.trns());
      return;
    }

    await storageService.addItem(item);
    await loadCart();
  }

  Future<void> increaseQty(CartItem item) async {
    if (item.availableQuantity > 0 && item.quantity >= item.availableQuantity) {
      ToastService.showError('myCart.moreThanStock'.trns());
      return;
    }

    item.quantity++;
    cartItems.refresh();
    await storageService.saveItems(cartItems.toList());
  }

  Future<void> decreaseQty(CartItem item) async {
    if (item.quantity > 1) {
      item.quantity--;
      cartItems.refresh();
      await storageService.saveItems(cartItems.toList());
    }
  }

  Future<void> removeItem(CartItem item) async {
    await storageService.removeItem(item.id);
    cartItems.removeWhere((stored) => stored.id == item.id);
    selectedItemIds.remove(item.id);
  }

  Future<void> removeItemById(String itemId) async {
    await storageService.removeItem(itemId);
    cartItems.removeWhere((stored) => stored.id == itemId);
    selectedItemIds.remove(itemId);
  }

  void toggleSelection(String itemId) {
    if (selectedItemIds.contains(itemId)) {
      selectedItemIds.remove(itemId);
    } else {
      selectedItemIds.add(itemId);
    }
    selectedItemIds.refresh();
  }

  bool isSelected(String itemId) {
    return selectedItemIds.contains(itemId);
  }

  List<CartItem> get selectedItems {
    return cartItems
        .where((item) => selectedItemIds.contains(item.id))
        .toList();
  }

  List<CartItem> get physicalItems {
    return cartItems
        .where((item) => _resolvedType(item.type) == 'physical')
        .toList();
  }

  List<CartItem> get digitalItems {
    return cartItems
        .where((item) => _resolvedType(item.type) == 'digital')
        .toList();
  }

  bool get hasPhysicalItems => physicalItems.isNotEmpty;

  bool get hasDigitalItems => digitalItems.isNotEmpty;

  bool get hasMixedSelectedTypes {
    if (selectedItems.length <= 1) {
      return false;
    }

    final selectedTypes = selectedItems
        .map((item) => _resolvedType(item.type))
        .toSet();

    return selectedTypes.length > 1;
  }

  bool get hasMultipleDifferentSelectedDigitalProducts {
    final selectedDigitalProductIds = selectedItems
        .where((item) => _resolvedType(item.type) == 'digital')
        .map((item) => item.productId)
        .toSet();

    return selectedDigitalProductIds.length > 1;
  }

  double get selectedAmount => selectedItems.fold(
    0,
    (sum, item) => sum + item.priceValue * item.quantity,
  );

  double get selectedDeliveryCharge {
    return selectedItems
        .where((item) => _resolvedType(item.type) == 'physical')
        .fold(
          0.0,
          (sum, item) => sum + (item.deliveryChargeValue * item.quantity),
        );
  }

  double get payableAmount {
    if (selectedItems.isEmpty) {
      return totalAmount;
    }
    return selectedAmount + selectedDeliveryCharge;
  }

  Future<void> proceedToSplitPayment() async {
    if (!await _ensureAuthorizedForCheckout()) {
      return;
    }

    if (!controller.isBnplActive) {
      ToastService.showError('kycVerification.withoutBnpl'.trns());
      return;
    }

    if (selectedItems.isEmpty) {
      ToastService.showError('myCart.selectProductFirst'.trns());
      return;
    }

    if (selectedItems.length > 1) {
      ToastService.showError('myCart.splitPaymentSingleProduct'.trns());
      return;
    }

    if (!_canCheckoutSelectedDigitalProducts()) {
      return;
    }

    Get.toNamed(
      BaseRoute.allPaymentOption,
      arguments: {
        'amount': (selectedAmount + selectedDeliveryCharge).toStringAsFixed(2),
        'product_price': selectedAmount.toStringAsFixed(2),
        'checkout_items': selectedItems
            .map(
              (item) => {
                'listing_id': int.tryParse(item.productId),
                'title': item.title,
                'quantity': item.quantity,
                'selected_attribute_ids': item.selectedAttributeIds,
              },
            )
            .toList(),
      },
    );
  }

  Future<void> proceedToFullPayment() async {
    if (!await _ensureAuthorizedForCheckout()) {
      return;
    }

    if (controller.kycNotVerified && !controller.isPurchaseKycActive) {
      ToastService.showError('kycVerification.withoutKyc'.trns());
      return;
    }
    if (selectedItems.isEmpty) {
      ToastService.showError('myCart.selectAtLeastOne'.trns());
      return;
    }

    if (hasMixedSelectedTypes) {
      ToastService.showError('myCart.mixedTypeOrder'.trns());
      return;
    }

    if (!_canCheckoutSelectedDigitalProducts()) {
      return;
    }

    Get.toNamed(
      BaseRoute.paymentOption,
      arguments: {
        'amount': selectedAmount.toStringAsFixed(2),
        'delivery_charge': selectedDeliveryCharge.toStringAsFixed(2),
        'isBnpl': false,
        'checkout_items': selectedItems
            .map(
              (item) => {
                'listing_id': int.tryParse(item.productId),
                'title': item.title,
                'quantity': item.quantity,
                'selected_attribute_ids': item.selectedAttributeIds,
              },
            )
            .toList(),
      },
    );
  }

  CartItem fromProduct({
    required String id,
    required String title,
    required String image,
    required String type,
    required String price,
    String deliveryCharge = '0.00',
    String? redirectUrl,
    Map<String, String> selectedAttributes = const {},
    List<String> selectedAttributeIds = const [],
    int availableQuantity = 0,
    int quantity = 1,
  }) {
    final cartItemId = _buildCartItemId(id, selectedAttributes);

    return CartItem(
      id: cartItemId,
      productId: id,
      title: title,
      image: image,
      type: type,
      price: price,
      deliveryCharge: deliveryCharge,
      redirectUrl: redirectUrl,
      selectedAttributes: Map<String, String>.from(selectedAttributes),
      selectedAttributeIds: List<String>.from(selectedAttributeIds),
      availableQuantity: availableQuantity,
      quantity: quantity,
    );
  }

  double get totalAmount =>
      cartItems.fold(0, (sum, item) => sum + item.priceValue * item.quantity);

  int get totalCartQuantity =>
      cartItems.fold(0, (sum, item) => sum + item.quantity);

  Future<bool> _ensureAuthorizedForCheckout() async {
    final hasAccess = await userController.hasAuthorizedAccess();
    if (hasAccess) {
      return true;
    }

    Get.toNamed(BaseRoute.loginOrSignUpRequired);
    return false;
  }

  bool _canCheckoutSelectedDigitalProducts() {
    if (!hasMultipleDifferentSelectedDigitalProducts) {
      return true;
    }

    ToastService.showError(
      'You cannot pay for multiple different digital products at once.',
    );
    return false;
  }

  void _syncSelectedItems() {
    final validIds = cartItems.map((item) => item.id).toSet();
    selectedItemIds.removeWhere((id) => !validIds.contains(id));
    selectedItemIds.refresh();
  }

  void gotoEditProduct(CartItem item) {
    Get.toNamed(
      BaseRoute.productDetailScreen,
      arguments: {
        'id': item.productId,
        'cart_item_id': item.id,
        'selected_attributes': item.selectedAttributes,
        'quantity': item.quantity,
      },
    );
  }

  String _buildCartItemId(
    String productId,
    Map<String, String> selectedAttributes,
  ) {
    if (selectedAttributes.isEmpty) {
      return productId;
    }

    final sortedEntries = selectedAttributes.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    final attributesKey = sortedEntries
        .map((entry) => '${entry.key}:${entry.value}')
        .join('|');

    return '${productId}_$attributesKey';
  }

  String _resolvedType(String? type) {
    final normalized = type?.trim().toLowerCase() ?? '';
    if (normalized == 'digital') {
      return 'digital';
    }
    return 'physical';
  }
}
