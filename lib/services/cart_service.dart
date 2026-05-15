import 'package:hive/hive.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartService {
  CartService(this._box) : _memoryBox = null;

  CartService.memory()
    : _box = null,
      _memoryBox = <String, Map<String, dynamic>>{};

  static const boxName = 'cart_items';

  final Box<dynamic>? _box;
  final Map<String, Map<String, dynamic>>? _memoryBox;

  List<CartItem> getItems(String username) {
    final items = <CartItem>[];

    for (final value in _values) {
      if (value is Map) {
        final item = CartItem.fromMap(value);
        if (item.username == username) {
          items.add(item);
        }
      }
    }

    items.sort((a, b) => a.product.title.compareTo(b.product.title));
    return items;
  }

  int getTotalQuantity(String username) {
    return getItems(username).fold(0, (total, item) => total + item.quantity);
  }

  double getTotalPrice(String username) {
    return getItems(username).fold(0, (total, item) => total + item.subtotal);
  }

  Future<int> addItem({
    required String username,
    required Product product,
    required int quantity,
  }) async {
    final key = _key(username, product.id);
    final existingValue = _get(key);
    final existingItem = existingValue is Map
        ? CartItem.fromMap(existingValue)
        : null;
    final currentQuantity = existingItem?.quantity ?? 0;

    if (product.stock <= 0) {
      return currentQuantity;
    }

    final newQuantity = (currentQuantity + quantity)
        .clamp(1, product.stock)
        .toInt();

    final item = CartItem(
      username: username,
      product: product,
      quantity: newQuantity,
    );
    await _put(key, item.toMap());
    return newQuantity;
  }

  Future<void> removeItem({
    required String username,
    required int productId,
  }) async {
    await _delete(_key(username, productId));
  }

  Future<void> setItemQuantity({
    required String username,
    required Product product,
    required int quantity,
  }) async {
    final key = _key(username, product.id);

    if (quantity <= 0 || product.stock <= 0) {
      await _delete(key);
      return;
    }

    final newQuantity = quantity.clamp(1, product.stock).toInt();
    final item = CartItem(
      username: username,
      product: product,
      quantity: newQuantity,
    );
    await _put(key, item.toMap());
  }

  String _key(String username, int productId) {
    return '${Uri.encodeComponent(username)}::$productId';
  }

  Iterable<dynamic> get _values {
    final box = _box;
    if (box != null) {
      return box.values;
    }
    return _memoryBox!.values;
  }

  dynamic _get(String key) {
    final box = _box;
    if (box != null) {
      return box.get(key);
    }
    return _memoryBox![key];
  }

  Future<void> _put(String key, Map<String, dynamic> value) async {
    final box = _box;
    if (box != null) {
      await box.put(key, value);
      return;
    }
    _memoryBox![key] = value;
  }

  Future<void> _delete(String key) async {
    final box = _box;
    if (box != null) {
      await box.delete(key);
      return;
    }
    _memoryBox!.remove(key);
  }
}
