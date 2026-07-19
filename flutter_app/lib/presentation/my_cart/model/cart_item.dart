class CartItem {
  final String id;
  final String productId;
  final String title;
  final String image;
  final String type;
  final String price;
  final String deliveryCharge;
  final String? redirectUrl;
  final Map<String, String> selectedAttributes;
  final List<String> selectedAttributeIds;
  final int availableQuantity;
  int quantity;

  CartItem({
    required this.id,
    required this.productId,
    required this.title,
    required this.image,
    required this.type,
    required this.price,
    this.deliveryCharge = '0.00',
    this.redirectUrl,
    this.selectedAttributes = const {},
    this.selectedAttributeIds = const [],
    this.availableQuantity = 0,
    this.quantity = 1,
  });

  double get priceValue => double.tryParse(price.replaceAll(',', '')) ?? 0;
  double get deliveryChargeValue =>
      double.tryParse(deliveryCharge.replaceAll(',', '')) ?? 0;

  String get selectedAttributesText {
    if (selectedAttributes.isEmpty) return '';
    return selectedAttributes.entries
        .map((entry) => '${entry.key}: ${entry.value}')
        .join(', ');
  }

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        id: json['id']?.toString() ?? '',
        productId: json['productId']?.toString() ?? json['id']?.toString() ?? '',
        title: json['title'] ?? '',
        type: json['type'] ?? '',
        image: json['image'] ?? '',
        redirectUrl: json['redirectUrl'] ?? '',
        price: json['price']?.toString() ?? '0.00',
        deliveryCharge: json['deliveryCharge']?.toString() ?? '0.00',
        selectedAttributes: json['selectedAttributes'] == null
            ? {}
            : Map<String, String>.from(
                (json['selectedAttributes'] as Map).map(
                  (key, value) => MapEntry(key.toString(), value.toString()),
                ),
              ),
        selectedAttributeIds: json['selectedAttributeIds'] == null
            ? []
            : List<String>.from(
                (json['selectedAttributeIds'] as List).map(
                  (item) => item.toString(),
                ),
              ),
        availableQuantity: json['availableQuantity'] ?? 0,
        quantity: json['quantity'] ?? 1,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'productId': productId,
        'title': title,
        'image': image,
        'type': type,
        'price': price,
        'deliveryCharge': deliveryCharge,
        'redirectUrl': redirectUrl,
        'selectedAttributes': selectedAttributes,
        'selectedAttributeIds': selectedAttributeIds,
        'availableQuantity': availableQuantity,
        'quantity': quantity,
      };
}
