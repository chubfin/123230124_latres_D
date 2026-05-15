import 'package:get/get.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import 'auth_controller.dart';

class CartController extends GetxController {
  CartController(this._cartService);

  final CartService _cartService;

  final items = <CartItem>[].obs;
  final totalQuantity = 0.obs;
  final totalPrice = 0.0.obs;

  String get username => Get.find<AuthController>().username.value;

  @override
  void onInit() {
    super.onInit();
    refreshCart();
  }

  void refreshCart() {
    final currentItems = _cartService.getItems(username);
    items.value = currentItems;
    totalQuantity.value = currentItems.fold(
      0,
      (total, item) => total + item.quantity,
    );
    totalPrice.value = currentItems.fold(
      0,
      (total, item) => total + item.subtotal,
    );
  }

  Future<int> addToCart({
    required Product product,
    required int quantity,
  }) async {
    final newQuantity = await _cartService.addItem(
      username: username,
      product: product,
      quantity: quantity,
    );
    refreshCart();
    return newQuantity;
  }

  Future<void> removeItem(CartItem item) async {
    await _cartService.removeItem(
      username: username,
      productId: item.product.id,
    );
    refreshCart();
  }

  Future<void> increaseQuantity(CartItem item) async {
    await _cartService.setItemQuantity(
      username: username,
      product: item.product,
      quantity: item.quantity + 1,
    );
    refreshCart();
  }

  Future<void> decreaseQuantity(CartItem item) async {
    await _cartService.setItemQuantity(
      username: username,
      product: item.product,
      quantity: item.quantity - 1,
    );
    refreshCart();
  }
}
