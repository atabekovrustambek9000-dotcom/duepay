import '../../all_payment_option/model/split_response_model.dart';
import '../model/order_now_request_model.dart';

class PaymentOptionParsedArguments {
  final Map<String, dynamic> sourceArguments;
  final double amount;
  final double deliveryCharge;
  final double productPrice;
  final bool isBnpl;
  final Split? selectedSplit;
  final List<OrderNowItem> checkoutItems;

  PaymentOptionParsedArguments({
    required this.sourceArguments,
    required this.amount,
    required this.deliveryCharge,
    required this.productPrice,
    required this.isBnpl,
    required this.selectedSplit,
    required this.checkoutItems,
  });
}

class PaymentOptionArgumentParser {
  static PaymentOptionParsedArguments parse(dynamic args) {
    if (args is Map) {
      final sourceArguments = Map<String, dynamic>.from(args);
      final rawSplit = args['selectedSpirit'];
      final rawCheckoutItems = args['checkout_items'];

      return PaymentOptionParsedArguments(
        sourceArguments: sourceArguments,
        amount: _parseAmount(args['amount']),
        deliveryCharge: _parseAmount(args['delivery_charge']),
        productPrice: _parseAmount(args['product_price']),
        isBnpl: args['isBnpl'] == true,
        selectedSplit: _parseSplit(rawSplit),
        checkoutItems: _parseCheckoutItems(rawCheckoutItems),
      );
    }

    return PaymentOptionParsedArguments(
      sourceArguments: const <String, dynamic>{},
      amount: 0.0,
      deliveryCharge: 0.0,
      productPrice: 0.0,
      isBnpl: args is bool ? args : false,
      selectedSplit: null,
      checkoutItems: const <OrderNowItem>[],
    );
  }

  static Split? _parseSplit(dynamic rawSplit) {
    if (rawSplit is Split) {
      return rawSplit;
    }

    if (rawSplit is Map) {
      return Split.fromJson(Map<String, dynamic>.from(rawSplit));
    }

    return null;
  }

  static List<OrderNowItem> _parseCheckoutItems(dynamic rawCheckoutItems) {
    if (rawCheckoutItems is! List) {
      return const <OrderNowItem>[];
    }

    return rawCheckoutItems
        .whereType<Map>()
        .map((item) => OrderNowItem.fromJson(Map<String, dynamic>.from(item)))
        .where((item) => item.listingId > 0)
        .toList();
  }

  static double _parseAmount(dynamic value) {
    if (value == null) return 0.0;
    final raw = value.toString().trim();
    if (raw.isEmpty) return 0.0;
    final cleaned = raw.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }
}
