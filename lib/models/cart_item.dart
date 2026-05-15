import 'product.dart';

class CartItem {
  const CartItem({
    required this.username,
    required this.product,
    required this.quantity,
  });

  final String username;
  final Product product;
  final int quantity;

  double get subtotal => product.price * quantity;

  String get formattedSubtotal => '\$${subtotal.toStringAsFixed(2)}';

  CartItem copyWith({String? username, Product? product, int? quantity}) {
    return CartItem(
      username: username ?? this.username,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  factory CartItem.fromMap(Map<dynamic, dynamic> map) {
    final rawProduct = map['product'];
    final productMap = rawProduct is Map ? rawProduct : const {};

    return CartItem(
      username: map['username']?.toString() ?? '',
      product: Product.fromMap(productMap),
      quantity: _asInt(map['quantity']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'product': product.toMap(),
      'quantity': quantity,
    };
  }

  static int _asInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
