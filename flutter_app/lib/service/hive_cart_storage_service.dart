import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../presentation/my_cart/model/cart_item.dart';

class HiveCartStorageService {
  static const String _boxName = 'cart_box';
  static const String _itemsKey = 'cart_items';

  Future<Box> _openBox() async {
    return Hive.openBox(_boxName);
  }

  Future<List<CartItem>> getItems() async {
    final box = await _openBox();
    final rawItems =
        (box.get(_itemsKey, defaultValue: <String>[]) as List).cast<String>();
    return rawItems.map((raw) => CartItem.fromJson(jsonDecode(raw))).toList();
  }

  Future<void> saveItems(List<CartItem> items) async {
    final box = await _openBox();
    final rawItems = items.map((item) => jsonEncode(item.toJson())).toList();
    await box.put(_itemsKey, rawItems);
  }

  Future<void> addItem(CartItem item) async {
    final items = await getItems();
    final index = items.indexWhere((stored) => stored.id == item.id);
    if (index != -1) {
      final updatedQuantity = items[index].quantity + item.quantity;
      final maxQuantity = item.availableQuantity;

      if (maxQuantity > 0 && updatedQuantity > maxQuantity) {
        items[index].quantity = maxQuantity;
      } else {
        items[index].quantity = updatedQuantity;
      }
    } else {
      items.add(item);
    }
    await saveItems(items);
  }

  Future<void> removeItem(String id) async {
    final items = await getItems();
    items.removeWhere((stored) => stored.id == id);
    await saveItems(items);
  }
}
