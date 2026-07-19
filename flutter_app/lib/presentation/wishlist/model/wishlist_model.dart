import '../../../common/model/local_product_attribute_model.dart';

class WishlistItem {
  final String id;
  final String title;
  final String image;
  final String price;
  final String type;
  final String? charge;
  final String? chargeType;
  final String? oldPrice;
  final String? discountText;
  final String? redirectUrl;
  final bool hasDiscount;
  final int quantity;
  final Map<String, List<LocalProductAttributeOption>> attributes;
  bool isFavorite;

  WishlistItem({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.type,
    required this.charge,
    required this.chargeType,
    this.oldPrice,
    this.discountText,
    this.redirectUrl,
    this.hasDiscount = false,
    this.quantity = 0,
    this.attributes = const {},
    this.isFavorite = true,
  });

  factory WishlistItem.fromJson(Map<String, dynamic> json) => WishlistItem(
    id: json['id']?.toString() ?? '',
    title: json['title'] ?? '',
    image: json['image'] ?? '',
    type: json['type'] ?? '',
    price: json['price']?.toString() ?? '0.00',
    charge: json['charge']?.toString(),
    chargeType: json['chargeType']?.toString(),
    oldPrice: json['oldPrice']?.toString(),
    discountText: json['discountText'],
    redirectUrl: json['redirectUrl'],
    hasDiscount: json['hasDiscount'] ?? false,
    quantity: json['quantity'] ?? 0,
    attributes: LocalProductAttributeMapper.fromJsonMap(json['attributes']),
    isFavorite: json['isFavorite'] ?? true,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'image': image,
    'price': price,
    'charge': charge,
    'chargeType': chargeType,
    'oldPrice': oldPrice,
    'type': type,
    'discountText': discountText,
    'hasDiscount': hasDiscount,
    'redirectUrl': redirectUrl,
    'quantity': quantity,
    'attributes': LocalProductAttributeMapper.toJsonMap(attributes),
    'isFavorite': isFavorite,
  };
}
