import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../presentation/wishlist/model/wishlist_model.dart';

class HiveWishlistStorageService {
  static const String _boxName = 'wishlist_box';
  static const String _itemsKey = 'wishlist_items';

  Future<Box> _openBox() async {
    return Hive.openBox(_boxName);
  }

  Future<List<WishlistItem>> getItems() async {
    final box = await _openBox();
    final rawItems =
        (box.get(_itemsKey, defaultValue: <String>[]) as List).cast<String>();
    return rawItems
        .map((raw) => WishlistItem.fromJson(jsonDecode(raw)))
        .toList();
  }

  Future<void> saveItems(List<WishlistItem> items) async {
    final box = await _openBox();
    final rawItems = items.map((item) => jsonEncode(item.toJson())).toList();
    await box.put(_itemsKey, rawItems);
  }

  Future<void> addItem(WishlistItem item) async {
    final items = await getItems();
    final exists = items.any((stored) => stored.id == item.id);
    if (exists) return;
    items.add(item);
    await saveItems(items);
  }

  Future<void> removeItem(String id) async {
    final items = await getItems();
    items.removeWhere((stored) => stored.id == id);
    await saveItems(items);
  }
}
