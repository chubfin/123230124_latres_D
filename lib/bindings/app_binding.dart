import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';
import '../services/auth_service.dart';
import '../services/cart_service.dart';
import '../services/product_service.dart';

class AppBinding extends Bindings {
  AppBinding({
    required this.authService,
    required this.cartService,
    required this.productService,
  });

  final AuthService authService;
  final CartService cartService;
  final ProductService productService;

  @override
  void dependencies() {
    Get.put(AuthController(authService), permanent: true);
    Get.put(ProductController(productService), permanent: true);
    Get.put(CartController(cartService), permanent: true);
  }
}
