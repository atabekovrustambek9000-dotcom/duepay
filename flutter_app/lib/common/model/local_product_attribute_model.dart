import '../../presentation/product_details/model/product_details_response_model.dart';

class LocalProductAttributeOption {
  final int? id;
  final String name;
  final String? price;
  final String? discountType;
  final String? discountAmount;
  final bool hasDiscount;
  final String? finalPrice;
  final int qty;

  const LocalProductAttributeOption({
    this.id,
    required this.name,
    this.price,
    this.discountType,
    this.discountAmount,
    this.hasDiscount = false,
    this.finalPrice,
    this.qty = 0,
  });

  factory LocalProductAttributeOption.fromProductAttribute(
    ProductAttributeOption option,
  ) {
    return LocalProductAttributeOption(
      id: option.id,
      name: option.name ?? '',
      price: option.price,
      discountType: option.discountType,
      discountAmount: option.discountAmount,
      hasDiscount: option.hasDiscount ?? false,
      finalPrice: option.finalPrice,
      qty: option.qty ?? 0,
    );
  }

  factory LocalProductAttributeOption.fromJson(Map<String, dynamic> json) {
    return LocalProductAttributeOption(
      id: json['id'],
      name: json['name'] ?? '',
      price: json['price']?.toString(),
      discountType: json['discountType'],
      discountAmount: json['discountAmount']?.toString(),
      hasDiscount: json['hasDiscount'] ?? false,
      finalPrice: json['finalPrice']?.toString(),
      qty: json['qty'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'discountType': discountType,
    'discountAmount': discountAmount,
    'hasDiscount': hasDiscount,
    'finalPrice': finalPrice,
    'qty': qty,
  };
}

class LocalProductAttributeMapper {
  static Map<String, List<LocalProductAttributeOption>> fromProductAttributes(
    Map<String, List<ProductAttributeOption>>? attributes,
  ) {
    if (attributes == null || attributes.isEmpty) {
      return {};
    }

    return attributes.map(
      (key, value) => MapEntry(
        key,
        value
            .map(LocalProductAttributeOption.fromProductAttribute)
            .toList(),
      ),
    );
  }

  static Map<String, List<LocalProductAttributeOption>> fromJsonMap(
    dynamic json,
  ) {
    if (json is! Map) {
      return {};
    }

    return json.map((key, value) {
      final items = value is List
          ? value
                .whereType<Map>()
                .map(
                  (item) => LocalProductAttributeOption.fromJson(
                    Map<String, dynamic>.from(item),
                  ),
                )
                .toList()
          : <LocalProductAttributeOption>[];

      return MapEntry(key.toString(), items);
    });
  }

  static Map<String, dynamic> toJsonMap(
    Map<String, List<LocalProductAttributeOption>> attributes,
  ) {
    return attributes.map(
      (key, value) => MapEntry(
        key,
        value.map((item) => item.toJson()).toList(),
      ),
    );
  }

  static Map<String, String> initialSelection(
    Map<String, List<LocalProductAttributeOption>> attributes,
  ) {
    final selection = <String, String>{};

    attributes.forEach((key, options) {
      if (options.isNotEmpty) {
        selection[key] = options.first.name;
      }
    });

    return selection;
  }

  static LocalProductAttributeOption? selectedOption(
    Map<String, List<LocalProductAttributeOption>> attributes,
    String key,
    String? selectedValue,
  ) {
    if (selectedValue == null || selectedValue.isEmpty) {
      return null;
    }

    final options = attributes[key] ?? [];
    for (final option in options) {
      if (option.name == selectedValue) {
        return option;
      }
    }

    return null;
  }

  static double parseAmount(String? value) {
    if (value == null || value.trim().isEmpty) return 0;
    return double.tryParse(value.replaceAll(',', '').trim()) ?? 0;
  }
}
