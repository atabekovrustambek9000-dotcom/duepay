import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as path;

import '../../address_book/model/address_model.dart';

class OrderNowRequestModel {
  final List<OrderNowItem> items;
  final AddressModel shippingAddress;
  final String paymentMode;
  final String? couponCode;
  final int? splitId;
  final String? gatewayCode;
  final Map<String, dynamic> customFields;

  OrderNowRequestModel({
    required this.items,
    required this.shippingAddress,
    required this.paymentMode,
    this.couponCode,
    this.splitId,
    this.gatewayCode,
    this.customFields = const {},
  });

  Future<FormData> toFormData() async {
    final formData = FormData();

    for (var itemIndex = 0; itemIndex < items.length; itemIndex++) {
      final item = items[itemIndex];
      formData.fields.add(
        MapEntry('items[$itemIndex][listing_id]', item.listingId.toString()),
      );
      formData.fields.add(
        MapEntry('items[$itemIndex][quantity]', item.quantity.toString()),
      );

      for (
        var attributeIndex = 0;
        attributeIndex < item.selectedAttributeIds.length;
        attributeIndex++
      ) {
        formData.fields.add(
          MapEntry(
            'items[$itemIndex][selected_attributes][$attributeIndex]',
            item.selectedAttributeIds[attributeIndex],
          ),
        );
      }
    }

    formData.fields.add(
      MapEntry('shipping_address', jsonEncode(shippingAddress.toJson())),
    );
    formData.fields.add(MapEntry('payment_mode', paymentMode));

    if (couponCode != null && couponCode!.trim().isNotEmpty) {
      formData.fields.add(MapEntry('coupon_code', couponCode!.trim()));
    }

    if (splitId != null) {
      formData.fields.add(MapEntry('split_id', splitId.toString()));
    }

    if (gatewayCode != null && gatewayCode!.trim().isNotEmpty) {
      formData.fields.add(MapEntry('gateway_code', gatewayCode!.trim()));
    }

    for (final entry in customFields.entries) {
      final key = 'customFields[${entry.key}]';
      final value = entry.value;

      if (value is File) {
        formData.files.add(
          MapEntry(
            key,
            await MultipartFile.fromFile(
              value.path,
              filename: path.basename(value.path),
            ),
          ),
        );
        continue;
      }

      if (value != null && value.toString().trim().isNotEmpty) {
        formData.fields.add(MapEntry(key, value.toString().trim()));
      }
    }

    return formData;
  }
}

class OrderNowItem {
  final int listingId;
  final int quantity;
  final List<String> selectedAttributeIds;

  OrderNowItem({
    required this.listingId,
    required this.quantity,
    this.selectedAttributeIds = const [],
  });

  factory OrderNowItem.fromJson(Map<String, dynamic> json) {
    return OrderNowItem(
      listingId: int.tryParse(json['listing_id'].toString()) ?? 0,
      quantity: int.tryParse(json['quantity'].toString()) ?? 1,
      selectedAttributeIds:
          (json['selected_attribute_ids'] as List? ?? const [])
              .map((item) => item.toString())
              .toList(),
    );
  }
}

class OrderNowShippingAddress {
  final String fullName;
  final String phone;
  final String state;
  final String city;
  final String address;

  OrderNowShippingAddress({
    required this.fullName,
    required this.phone,
    required this.state,
    required this.city,
    required this.address,
  });

  Map<String, dynamic> toJson() => {
    'full_name': fullName,
    'phone': phone,
    'state': state,
    'city': city,
    'address': address,
  };
}
